# Attribution

The query semantics follow the LDBC Financial Benchmark (FinBench) specification,
Transaction workload, complex reads 1-12 and simple reads 1-6
(https://github.com/ldbc/ldbc_finbench_docs, Apache License 2.0, Copyright LDBC Council).
Official SF0.1 parameters (`params/complex_<n>`) come from the LDBC FinBench data generator.

The Cypher texts were written for this repository's schema. Their structure is partly
based on the unvalidated draft implementations in
https://github.com/ldbc/ldbc_finbench_transaction_impls (`neo4j/queries/`,
`galaxybase-cypher/queries/`; Apache License 2.0, Copyright LDBC Council and
contributors). The SQL texts (`*.sql`) and engine-specific overrides
(`*.<engine>.cypher`) are derived from these Cypher texts.
