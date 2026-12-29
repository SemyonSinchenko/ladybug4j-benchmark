# Query authoring guide (how to add / port benchmark queries)

## Layout
`queries/<group>/<id>.toml` (metadata) + `<id>.cypher` (default Cypher, reference text,
runs on neo4j-community) + `<id>.sql` (SQL/PGQ for duckpgq) + optional
`<id>.<engine>.cypher` override (ladybug | lance-csr | relate). Group = directory path
(e.g. `snb-bi`, `custom/fanout`). See `src/lb4j_bench/queries/catalog.py` docstring.

```toml
dataset = "snb"                     # lsqb | snb | finbench
title = "BI 1: posting summary"
[params]                            # omit for no parameters
sql = "SELECT datetime FROM {params:bi-1} LIMIT 5"   # DuckDB over canonical parquet
count = 5
# placeholders: {Label} -> node parquet, {TYPE:Src:Dst} -> edge parquet,
# {params:name} -> data/canonical/<ds>/params/<name>.parquet
# column names of the SQL result = Cypher $parameter names (and duckdb $names)
```
Bindings: 5 per query (deterministic: ORDER BY a key, never random()).
Seed samples of Persons (custom/frontier, cycles, factorization): one `list<int64>`
parameter `$personIds` (Cypher `a.id IN $personIds`, duckpgq `list_contains($personIds, a.id)`),
pseudo-random but reproducible: rank `(r * 7919 + k * 104729) % 1000003` over the dense id rank.
Size heavy patterns against Neo4j at SF1 first (global 4-cycles took it 242 s of the 300 s limit).

## Schemas (see data/canonical/<dataset>/schema.json)
- Node tables are concrete labels; `id` int64 is the key. Abstract labels
  (SNB/LSQB: Message = Post|Comment, Place = City|Country|Continent,
  Organisation = Company|University) exist as real labels only in neo4j and relate.
  ladybug + lance-csr: write `(m:Post:Comment)` (= either label, NOT both!).
- Edge types with several (src,dst) pairs exist (e.g. REPLY_OF Comment->Post and
  Comment->Comment). KNOWS is stored once per pair: use undirected `-[:KNOWS]-`.
- Temporal: canonical timestamps are naive UTC. neo4j stores DATETIME (adapter makes
  params tz-aware UTC), relate LocalDateTime, ladybug/duckdb TIMESTAMP. DATE params
  of BI are delivered as timestamps at midnight (as the official LDBC driver does).
- duckpgq: plain tables named like node labels; edge tables `<Src>_<TYPE>_<Dst>`
  with columns (src, dst, props...), plus union tables for abstract labels
  (`Message`, `Message_HAS_TAG_Tag`, `Comment_REPLY_OF_Message`, ...). One property
  graph `g`; PGQ edge labels = edge table names. Plain SQL is fine where PGQ adds
  nothing; parameters as `$name`.

## Results and validation
- Return scalar or list-of-scalar columns only (no nodes/paths/maps).
- Same column names in every engine's text (compared case-insensitively, by name).
- Canonical values: integral DECIMALs compare exactly with ints (a 128-bit sum vs int64);
  other decimals and floats to 9 significant digits. Ladybug cannot sum DECIMAL: sum exact
  integer units (`CAST(x * CAST(100 AS DECIMAL(3, 0)) AS INT64)`; an untyped `* 100` on a
  wide DECIMAL overflows precision 38). Examples: `queries/custom/decimal/`.
- Reference = neo4j-community output; others must match (multiset of rows; floats to
  9 significant digits). Make ORDER BY ... LIMIT deterministic (tie-break by ids).
  If Neo4j cannot express a query (e.g. DECIMAL), set `[validate] reference = "<engine>"`
  in its toml; it is never chosen implicitly.
- lance-csr rejects `//` and `/* */` comments: its overrides carry none.
- lance-csr (0.21) has no CAST / DECIMAL literal / INTERVAL / duration / date_trunc and its
  variable-length hops are trails (no repeated edge; separate MATCH clauses do allow repeats).
  Exact DECIMAL math: multiply the inequality through to integer constants (DECIMAL x int stays
  DECIMAL). Worked ports: `queries/custom/temporal/NOTES.md`.
- Neo4j ids are `id:LONG` properties (+ anonymous `:ID(Label)`); integer params match.
- An override must be semantically identical, changing only syntax the engine lacks.
  If an engine cannot express a query, do not fake it: leave no override (it reports
  error / not_implemented) and record why in `queries/<group>/NOTES.md`. If the default
  text would otherwise run and fail misleadingly (e.g. a parse error on a comment), add
  `[not_implemented] <engine> = "reason"` to the toml. If the engine itself rejects the
  official text with a clear error, keep that (it is the engine's own answer).
- Third-party query texts keep their license; attribute in `queries/<group>/NOTICE.md`.

## Testing (correctness only; timings on a dev box are meaningless)
```bash
export LB4J_NEO4J_PORT=77xx LB4J_NEO4J_HOME_SUFFIX=-<you>   # private neo4j copy
uv run lb4j-bench run -e all -d snb-sf0.1 -g <group> [-q id1,id2] --profile dev-agent \
   --rounds 1 --warmup-max 1 --timeout 120 --no-drop-caches --run-id <you>-<n>
cat results/summary/<you>-<n>.md       # status / validation per engine
cat results/raw/<you>-<n>/status.jsonl # error messages
```
Inspect outputs: `results/raw/<run>/outputs/<ds>/<engine>/<group>/<id>/b<i>.parquet`.
Probe an engine interactively: see `lb4j_bench.engines.registry` + `EngineContext`
(workdir `data/engines/<engine>/<dataset>`, config via `harness.config.engine_config`).
