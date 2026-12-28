# Relate does not cache query results (checked with relate-db 1.7.0)

Relate's speed on triangles, FinBench and extend looked suspicious, so we
checked whether it returns cached results after warm-up. It does not:

- In the SF1 runs, the first execution of each query in a fresh process
  (warm-up round 0) is about as fast as the measured median. That holds for
  parameterless queries too: triangles t1 runs 43 ms cold vs 35 ms warm, and
  LSQB and BI are within 1.0–1.4×.
- Repeated vs never-seen parameters (is1, is4, e1, tcr3 at SF0.1) give the same
  per-call cost. Altered query text gives the same cost as well.
- The binary has a *plan* cache (`relate::plan_cache`, which auto-parameterizes
  literals), a regex cache and a WCOJ plan cache, but no result cache.
  `CALL db.clearQueryCaches()` is listed but returns `ProcedureNotFound`.

What does speed up: sub-millisecond point queries run 1.3–3× faster after the
first call. That comes from the plan cache; Neo4j's warm-up shows the same
effect (2–6× on these queries).

Neo4j's warm floor is about 0.7–1 ms per query, mostly Bolt round-trip and
transaction overhead, while embedded Relate answers point queries in tens to
hundreds of microseconds. That is why Relate wins on FinBench and extend.

Re-check this when upgrading Relate: compare repeated params vs fresh params,
and warm-up round 0 vs the measured median.
