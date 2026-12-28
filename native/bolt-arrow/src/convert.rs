//! Bolt values <-> Arrow columns / Python parameters.
//!
//! Result columns are built in Rust, one typed Arrow builder per column. The
//! column type is fixed by the first non-null value; leading nulls are
//! back-filled once the type is known. Mixed types in one column are an error
//! (benchmark queries must return well-typed columns). Lists (of any supported
//! type, nested) become Arrow `list<...>` columns.

use std::sync::Arc;

use arrow_array::builder::{
    BooleanBuilder, Date32Builder, Float64Builder, Int64Builder, StringBuilder,
    TimestampNanosecondBuilder,
};
use arrow_array::{Array, ArrayRef, ListArray, NullArray};
use arrow_buffer::{NullBuffer, OffsetBuffer, ScalarBuffer};
use arrow_schema::Field;
use chrono::{DateTime, FixedOffset, NaiveDate, NaiveDateTime};
use neo4rs::{BoltDate, BoltDateTime, BoltList, BoltLocalDateTime, BoltMap, BoltType};
use pyo3::exceptions::PyTypeError;
use pyo3::prelude::*;
use pyo3::types::{PyBool, PyDict, PyFloat, PyInt, PyList, PyString, PyTuple};

pub enum Column {
    /// No non-null value seen yet; holds the number of leading nulls.
    Unknown(usize),
    Bool(BooleanBuilder),
    Int(Int64Builder),
    Float(Float64Builder),
    Str(StringBuilder),
    Date(Date32Builder),
    /// LocalDateTime -> timestamp[ns] without tz.
    LocalTs(TimestampNanosecondBuilder),
    /// DateTime (with offset) -> timestamp[ns, UTC].
    Ts(TimestampNanosecondBuilder),
    List {
        offsets: Vec<i32>,
        valid: Vec<bool>,
        child: Box<Column>,
    },
}

const UNIX_EPOCH_DATE: NaiveDate = NaiveDate::from_ymd_opt(1970, 1, 1).unwrap();

fn type_name(v: &BoltType) -> &'static str {
    match v {
        BoltType::String(_) => "String",
        BoltType::Boolean(_) => "Boolean",
        BoltType::Map(_) => "Map",
        BoltType::Null(_) => "Null",
        BoltType::Integer(_) => "Integer",
        BoltType::Float(_) => "Float",
        BoltType::List(_) => "List",
        BoltType::Node(_) => "Node",
        BoltType::Relation(_) => "Relationship",
        BoltType::UnboundedRelation(_) => "UnboundedRelationship",
        BoltType::Point2D(_) => "Point2D",
        BoltType::Point3D(_) => "Point3D",
        BoltType::Bytes(_) => "Bytes",
        BoltType::Path(_) => "Path",
        BoltType::Duration(_) => "Duration",
        BoltType::Date(_) => "Date",
        BoltType::Time(_) => "Time",
        BoltType::LocalTime(_) => "LocalTime",
        BoltType::DateTime(_) => "DateTime",
        BoltType::LocalDateTime(_) => "LocalDateTime",
        BoltType::DateTimeZoneId(_) => "DateTimeZoneId",
    }
}

fn ts_err(col: &str) -> String {
    format!("column `{col}`: timestamp out of range for timestamp[ns]")
}

impl Column {
    fn init(v: &BoltType, nulls: usize, col: &str) -> Result<Self, String> {
        let mut c = match v {
            BoltType::Boolean(_) => Column::Bool(BooleanBuilder::new()),
            BoltType::Integer(_) => Column::Int(Int64Builder::new()),
            BoltType::Float(_) => Column::Float(Float64Builder::new()),
            BoltType::String(_) => Column::Str(StringBuilder::new()),
            BoltType::Date(_) => Column::Date(Date32Builder::new()),
            BoltType::LocalDateTime(_) => Column::LocalTs(TimestampNanosecondBuilder::new()),
            BoltType::DateTime(_) => {
                Column::Ts(TimestampNanosecondBuilder::new().with_timezone("UTC"))
            }
            BoltType::List(_) => Column::List {
                offsets: vec![0],
                valid: Vec::new(),
                child: Box::new(Column::Unknown(0)),
            },
            other => {
                return Err(format!(
                    "column `{col}`: Bolt type {} is not supported; return scalar \
                     properties (e.g. n.id) instead of graph entities or maps",
                    type_name(other)
                ))
            }
        };
        c.append_nulls(nulls);
        Ok(c)
    }

    fn append_nulls(&mut self, n: usize) {
        match self {
            Column::Unknown(k) => *k += n,
            Column::Bool(b) => b.append_nulls(n),
            Column::Int(b) => b.append_nulls(n),
            Column::Float(b) => b.append_nulls(n),
            Column::Str(b) => {
                for _ in 0..n {
                    b.append_null()
                }
            }
            Column::Date(b) => b.append_nulls(n),
            Column::LocalTs(b) | Column::Ts(b) => b.append_nulls(n),
            Column::List { offsets, valid, .. } => {
                let last = *offsets.last().unwrap();
                offsets.extend(std::iter::repeat_n(last, n));
                valid.extend(std::iter::repeat_n(false, n));
            }
        }
    }

    /// Append one value; `None` (missing key) and Bolt `Null` are nulls.
    pub fn push(&mut self, v: Option<&BoltType>, col: &str) -> Result<(), String> {
        let v = match v {
            None | Some(BoltType::Null(_)) => {
                self.append_nulls(1);
                return Ok(());
            }
            Some(v) => v,
        };
        if let Column::Unknown(n) = self {
            *self = Column::init(v, *n, col)?;
        }
        match (self, v) {
            (Column::Bool(b), BoltType::Boolean(x)) => b.append_value(x.value),
            (Column::Int(b), BoltType::Integer(x)) => b.append_value(x.value),
            (Column::Float(b), BoltType::Float(x)) => b.append_value(x.value),
            (Column::Str(b), BoltType::String(x)) => b.append_value(&x.value),
            (Column::Date(b), BoltType::Date(x)) => {
                let d = NaiveDate::try_from(x).map_err(|e| format!("column `{col}`: {e}"))?;
                b.append_value((d - UNIX_EPOCH_DATE).num_days() as i32)
            }
            (Column::LocalTs(b), BoltType::LocalDateTime(x)) => {
                let t = NaiveDateTime::try_from(x).map_err(|e| format!("column `{col}`: {e}"))?;
                b.append_value(
                    t.and_utc()
                        .timestamp_nanos_opt()
                        .ok_or_else(|| ts_err(col))?,
                )
            }
            (Column::Ts(b), BoltType::DateTime(x)) => {
                let t = DateTime::<FixedOffset>::try_from(x)
                    .map_err(|e| format!("column `{col}`: {e}"))?;
                b.append_value(t.timestamp_nanos_opt().ok_or_else(|| ts_err(col))?)
            }
            (
                Column::List {
                    offsets,
                    valid,
                    child,
                },
                BoltType::List(items),
            ) => {
                for item in items.iter() {
                    child.push(Some(item), col)?;
                }
                let last = *offsets.last().unwrap();
                offsets.push(last + items.len() as i32);
                valid.push(true);
            }
            (_, other) => {
                return Err(format!(
                    "column `{col}`: mixed types in one column (got {})",
                    type_name(other)
                ))
            }
        }
        Ok(())
    }

    pub fn finish(self) -> ArrayRef {
        match self {
            Column::Unknown(n) => Arc::new(NullArray::new(n)),
            Column::Bool(mut b) => Arc::new(b.finish()),
            Column::Int(mut b) => Arc::new(b.finish()),
            Column::Float(mut b) => Arc::new(b.finish()),
            Column::Str(mut b) => Arc::new(b.finish()),
            Column::Date(mut b) => Arc::new(b.finish()),
            Column::LocalTs(mut b) | Column::Ts(mut b) => Arc::new(b.finish()),
            Column::List {
                offsets,
                valid,
                child,
            } => {
                let values = child.finish();
                let field = Arc::new(Field::new("item", values.data_type().clone(), true));
                let nulls = NullBuffer::from(valid);
                Arc::new(ListArray::new(
                    field,
                    OffsetBuffer::new(ScalarBuffer::from(offsets)),
                    values,
                    Some(nulls),
                ))
            }
        }
    }
}

/// Python query parameter -> Bolt value: None, bool, int, float, str, list/tuple, dict,
/// datetime.date, datetime.datetime (aware -> DateTime, naive -> LocalDateTime).
pub fn py_to_bolt(obj: &Bound<'_, PyAny>) -> PyResult<BoltType> {
    if obj.is_none() {
        return Ok(BoltType::Null(neo4rs::BoltNull));
    }
    // bool before int: Python bool is a subclass of int.
    if obj.is_instance_of::<PyBool>() {
        return Ok(obj.extract::<bool>()?.into());
    }
    if obj.is_instance_of::<PyInt>() {
        return Ok(obj.extract::<i64>()?.into());
    }
    if obj.is_instance_of::<PyFloat>() {
        return Ok(obj.extract::<f64>()?.into());
    }
    if obj.is_instance_of::<PyString>() {
        return Ok(obj.extract::<String>()?.into());
    }
    if obj.is_instance_of::<PyList>() || obj.is_instance_of::<PyTuple>() {
        let mut list = BoltList::new();
        for item in obj.try_iter()? {
            list.push(py_to_bolt(&item?)?);
        }
        return Ok(BoltType::List(list));
    }
    if let Ok(d) = obj.cast::<PyDict>() {
        let mut map = BoltMap::new();
        for (k, v) in d.iter() {
            map.put(k.extract::<String>()?.into(), py_to_bolt(&v)?);
        }
        return Ok(BoltType::Map(map));
    }
    let dt_mod = obj.py().import("datetime")?;
    // datetime before date: datetime.datetime is a subclass of datetime.date.
    if obj.is_instance(&dt_mod.getattr("datetime")?)? {
        if obj.getattr("tzinfo")?.is_none() {
            let t: NaiveDateTime = obj.extract()?;
            return Ok(BoltType::LocalDateTime(BoltLocalDateTime::from(t)));
        }
        let t: DateTime<FixedOffset> = obj.extract()?;
        return Ok(BoltType::DateTime(BoltDateTime::from(t)));
    }
    if obj.is_instance(&dt_mod.getattr("date")?)? {
        let d: NaiveDate = obj.extract()?;
        return Ok(BoltType::Date(BoltDate::from(d)));
    }
    Err(PyTypeError::new_err(format!(
        "unsupported query parameter type: {}",
        obj.get_type().name()?
    )))
}
