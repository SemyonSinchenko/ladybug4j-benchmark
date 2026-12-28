# spill

Out-of-core workloads on SNB (meant for SF1 and up). Each query's working set (hash tables,
sort runs, join build sides) is several times larger than the engine's memory, while the
result is a handful of aggregate rows (or a 10-row page), so result transfer is not what is
measured.

| group | id | what it isolates |
|-------|----|------------------|
| `spill/join` | j1 | aggregate T(Person, Comment) = matching interest tags, joined on (Person, Comment) with the raw "a friend liked it" rows (+ `Comment.length` payload) |
| `spill/join` | j2 | aggregate T(Person, Post) joined with aggregate F(Person, Post) = #friends who liked it (aggregate ⋈ aggregate) |
| `spill/planner` | pl1 | Person-KNOWS-Person<-HAS_CREATOR-Message paths grouped by Person (OPTIONAL MATCH, zero kept): O(\|E\|) input, O(\|V\|) groups; log10 histogram |
| `spill/planner` | pl2 | 2-hop KNOWS paths grouped by start Person, LEFT JOIN Person (zero kept); summary |
| `spill/agg` | a1 | distinct (liker, co-liker) pairs over shared LIKES; summary |
| `spill/agg` | a2 | distinct (Person, Tag) pairs over the tags of friends' Messages; summary |
| `spill/sort` | so1 | full sort of all 2-hop KNOWS paths by both last names (+ ids), page in the middle |
| `spill/sort` | so2 | full sort of all (Person, friend's Post) pairs by `Post.content` (+ ids), page in the middle |

Each `.toml` carries a rough working-set estimate (SF0.1 measured, SF1 extrapolated).

## How they are run

- Profile `configs/profiles/aws-spill.toml` (SNB SF1): every engine process runs under limits
  `configs/limits/spill.toml` (2 GiB cgroup cap, no swap), and each engine's own budget is
  ~1 GiB (Neo4j heap 1g + page cache 512m, Ladybug buffer pool 1 GiB, DuckDB
  `memory_limit = 1GiB`; lance-csr has no memory setting).
- The sort queries take `skip` = half the row count from `[params]` (computed per dataset),
  so `SKIP/OFFSET ... LIMIT 10` needs the whole sorted input, not a top-k heap.
- Orderings are total (ids as tie-breakers), so every engine must return the same rows.

## Not supported vs. failed

- Every toml sets `engines = [...]`. Engines not listed are recorded as **n/s** (not
  supported): Relate is an in-memory engine with no out-of-core execution.
- A listed engine that runs out of memory, is killed by the cgroup, or times out is recorded
  as such (`oom` / `error` / `timeout`); it is never retried or dropped. Neo4j Community has
  no spilling operators (its transaction memory pool is a hard limit), so OOM errors from it
  at SF1 are an expected result, not a bug in the query.
- Validation uses neo4j-community as reference when it succeeds; otherwise the report falls
  back to the first engine that ran ok (see `NOTES.md`).
