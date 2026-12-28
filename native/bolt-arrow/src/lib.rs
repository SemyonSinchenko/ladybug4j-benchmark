//! Thin pyo3 wrapper over neo4rs.
//!
//! The whole query (send, stream all records, build Arrow columns) runs in Rust
//! with the GIL released; Python only receives a finished `pyarrow.Table`.
//! This puts Bolt engines on the same footing as engines with native Arrow
//! output (no per-row Python loop inside the timed region).

mod convert;

use std::sync::Arc;

use arrow_array::RecordBatch;
use arrow_schema::{Field, Schema};
use neo4rs::{BoltMap, ConfigBuilder, Graph, Query};
use pyo3::create_exception;
use pyo3::exceptions::PyException;
use pyo3::prelude::*;
use pyo3::types::PyDict;
use pyo3_arrow::PyTable;
use tokio::runtime::Runtime;

use convert::{py_to_bolt, Column};

create_exception!(_native, BoltError, PyException);

fn err<E: std::fmt::Display>(e: E) -> PyErr {
    BoltError::new_err(e.to_string())
}

#[pyclass(frozen)]
struct BoltClient {
    rt: Runtime,
    graph: Graph,
}

impl BoltClient {
    fn build_query(cypher: &str, params: Option<&Bound<'_, PyDict>>) -> PyResult<Query> {
        let mut q = neo4rs::query(cypher);
        if let Some(p) = params {
            for (k, v) in p.iter() {
                q = q.param(&k.extract::<String>()?, py_to_bolt(&v)?);
            }
        }
        Ok(q)
    }
}

/// Fully consumes a result stream into Arrow. Columns are ordered by name
/// (neo4rs does not preserve RETURN order); empty results have no columns.
async fn collect_arrow(graph: &Graph, q: Query) -> Result<(Vec<RecordBatch>, Arc<Schema>), String> {
    let mut stream = graph.execute(q).await.map_err(|e| e.to_string())?;
    let mut names: Vec<String> = Vec::new();
    let mut cols: Vec<Column> = Vec::new();
    let mut nrows = 0usize;
    while let Some(row) = stream.next().await.map_err(|e| e.to_string())? {
        let map: BoltMap = row.to_strict().map_err(|e| e.to_string())?;
        if nrows == 0 {
            names = map.value.keys().map(|k| k.value.clone()).collect();
            names.sort_unstable();
            cols = names.iter().map(|_| Column::Unknown(0)).collect();
        }
        for (name, col) in names.iter().zip(cols.iter_mut()) {
            col.push(map.value.get(name.as_str()), name)?;
        }
        nrows += 1;
    }
    let arrays: Vec<_> = cols.into_iter().map(Column::finish).collect();
    let fields: Vec<Field> = names
        .iter()
        .zip(&arrays)
        .map(|(n, a)| Field::new(n, a.data_type().clone(), true))
        .collect();
    let schema = Arc::new(Schema::new(fields));
    if arrays.is_empty() {
        return Ok((vec![], schema));
    }
    let batch = RecordBatch::try_new(schema.clone(), arrays).map_err(|e| e.to_string())?;
    Ok((vec![batch], schema))
}

#[pymethods]
impl BoltClient {
    #[new]
    #[pyo3(signature = (uri, user, password, database=None, fetch_size=None, max_connections=None, bolt_version=None))]
    #[allow(clippy::too_many_arguments)]
    fn new(
        py: Python<'_>,
        uri: String,
        user: String,
        password: String,
        database: Option<String>,
        fetch_size: Option<usize>,
        max_connections: Option<usize>,
        bolt_version: Option<String>,
    ) -> PyResult<Self> {
        // Offered protocol (process-wide in the vendored neo4rs): 4.1/4.0 by default; only
        // "4.4" (Relate) or only "5.0" (Ladybug4j) for servers without 4.1.
        neo4rs::set_offer_only(bolt_version.as_deref()).map_err(err)?;
        let rt = tokio::runtime::Builder::new_current_thread()
            .enable_all()
            .build()
            .map_err(err)?;
        let mut cfg = ConfigBuilder::default()
            .uri(uri)
            .user(user)
            .password(password);
        if let Some(db) = database {
            cfg = cfg.db(db);
        }
        if let Some(n) = fetch_size {
            cfg = cfg.fetch_size(n);
        }
        if let Some(n) = max_connections {
            cfg = cfg.max_connections(n);
        }
        let cfg = cfg.build().map_err(err)?;
        let graph = py
            .detach(|| rt.block_on(Graph::connect(cfg)))
            .map_err(err)?;
        Ok(BoltClient { rt, graph })
    }

    /// Run a query and return all rows as a pyarrow.Table.
    #[pyo3(signature = (cypher, params=None))]
    fn query_arrow<'py>(
        &self,
        py: Python<'py>,
        cypher: &str,
        params: Option<&Bound<'py, PyDict>>,
    ) -> PyResult<Bound<'py, PyAny>> {
        let q = Self::build_query(cypher, params)?;
        let (batches, schema) = py
            .detach(|| self.rt.block_on(collect_arrow(&self.graph, q)))
            .map_err(BoltError::new_err)?;
        PyTable::try_new(batches, schema)?.into_pyarrow(py)
    }

    /// Run a query and drain all records without building Arrow; returns the
    /// row count. Useful to separate client decoding cost when profiling.
    #[pyo3(signature = (cypher, params=None))]
    fn query_drain(
        &self,
        py: Python<'_>,
        cypher: &str,
        params: Option<&Bound<'_, PyDict>>,
    ) -> PyResult<u64> {
        let q = Self::build_query(cypher, params)?;
        py.detach(|| {
            self.rt.block_on(async {
                let mut stream = self.graph.execute(q).await?;
                let mut n = 0u64;
                while stream.next().await?.is_some() {
                    n += 1;
                }
                Ok::<_, neo4rs::Error>(n)
            })
        })
        .map_err(err)
    }

    /// Run a statement and discard results (DDL, writes, admin calls).
    #[pyo3(signature = (cypher, params=None))]
    fn execute(
        &self,
        py: Python<'_>,
        cypher: &str,
        params: Option<&Bound<'_, PyDict>>,
    ) -> PyResult<()> {
        let q = Self::build_query(cypher, params)?;
        py.detach(|| self.rt.block_on(self.graph.run(q)))
            .map_err(err)
    }
}

#[pymodule]
fn _native(m: &Bound<'_, PyModule>) -> PyResult<()> {
    m.add_class::<BoltClient>()?;
    m.add("BoltError", m.py().get_type::<BoltError>())?;
    Ok(())
}
