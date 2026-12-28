# FinBench Transaction reads: notes

**These queries come from the specification. They are not an audited
implementation.** No finished official Neo4j implementation exists. The texts here
were written from the FinBench spec: the query YAML files and pattern figures in
`ldbc_finbench_docs`. They were checked against the draft implementations (see
`NOTICE.md`) and adapted to this repo's canonical schema. Neo4j and Relate
are independent openCypher engines, and they agree on every binding we tried.

## Conventions (all queries)

- Schema mapping: spec `timestamp` -> `createTime`; `Account.type` ->
  `accountType`; `Medium.type` -> `mediumType`.
- Time windows are exclusive: `startTime < t < endTime`.
- **Truncation is ignored.** `truncationLimit`/`truncationOrder` mean "sort the
  edges per step, then keep the first N". The engines cannot express that the same
  way, so the params SQL does not bind these values.
- Rounding: results are rounded to 3 decimals with `round(x, 3)`. lance-csr only
  has 1-arg `round`, so its overrides use `round(x * 1000) / 1000`.
- The spec's `ORDER BY` is kept. Validation compares results as multisets.
- Paths are trails: no edge repeats, as in Cypher. Wherever timestamps must
  ascend strictly, trail and walk semantics give the same results.

## Per-query semantics and deviations

- tcr1: TRANSFER trails of 1..3 hops with strictly ascending createTime; every edge
  and the SIGN_IN edge lie in the window; the Medium is blocked. Returns DISTINCT
  (otherId, accountDistance, mediumId, mediumType). An account reached at several
  distances appears once per distance. The start account can come back via a
  time-ascending cycle.
- tcr2: accounts `other` with an ascending 1..3-hop TRANSFER trail (in the window)
  into an account the person owns. Loans count if their DEPOSIT into `other` falls
  in the window. Each loan is counted once per `other` when summing loanAmount and
  balance. The spec's result table has no `numLoans`, so none is returned.
- tcr3: shortest TRANSFER path with all edges in the window, no hop limit; -1 if
  there is no path. duckpgq: BFS as a recursive CTE (`USING KEY`). ladybug:
  `SHORTEST 1..30`, the engine's maximum depth, so it matches only when the shortest
  path has at most 30 hops. With window filtering, SF0.1 already has 28-hop shortest
  paths.
- tcr4: follows the spec's *result-field* definitions: edge2 = other->src and
  edge3 = dst->other. The description text swaps them. Returns nothing unless
  src->dst has a transfer in the window.
- tcr5: a path is returned as the list of account ids (scalar list, not a Path
  value), plus a `pathLength` column for the spec's sort. Paths are DISTINCT, have
  no repeated accounts, and their timestamps ascend.
- tcr6: no `accountType = 'card'` filter. The data has 'credit card', 'debit card'
  and 'prepaid card', and the parameter generator already picks the accounts.
  "More than 3 transfer-ins" counts TRANSFER edges.
- tcr7: numSrc/numDst count distinct accounts. inOutRatio is -1 when there is no
  edge2.
- tcr8: **simplified "upstream" rule.** Each edge on the 1..3-hop TRANSFER|WITHDRAW
  trail needs `amount > threshold * amount of the previous edge`; for the first
  edge, the previous edge is the DEPOSIT. The spec defines upstream as the summed
  transfer-in of the source account. That rule cannot be written as a per-path
  pattern the same way in every engine. All official thresholds are 0, so every
  definition gives the same result for them. Timestamps need not ascend (the spec
  does not ask for it). ratio = sum over the distinct last edges into dst /
  loan.loanAmount. minDistanceFromLoan = minimum hops + 1 (the deposit edge counts).
- tcr9: edge1..edge4 are independent; edge1 and edge2 need not involve the same
  loan. The -1 cases are decided by edge counts.
- tcr10: Jaccard similarity of the sets of distinct companies each person invested
  in within the window. Returns 0 when both sets are empty.
- tcr11: persons reachable over >= 1 GUARANTEE edges in the window, at any depth
  (set semantics). The start person is included if it lies on a cycle. APPLY has
  no time filter. Loans are distinct. ladybug: `TRAIL 1..30`. Max BFS depth at
  SF0.1 is 11.
- tcr12: "company account" = an account owned by a Company (OWN edge).
- tsr2: a sum over no edges is 0 and a max is -1.
- tsr3: edge2 = all transfer-ins in the window, as the text says; the pattern
  figure applies no window to edge2. edge1 = the subset from blocked accounts with
  amount > threshold.
- tsr6: one row per distinct blocked dstId (dst != the given account), instead of
  `collect()`.

## Parameters

- Complex reads use the first 5 rows of the official `complex_<n>` files, in file
  order. complex_6 has only 2 rows. Epoch millis become naive UTC timestamps.
  Truncation columns are dropped.
- **The official SF0.1 parameters barely match the SF0.1 data.** None of the 36
  complex_4 pairs has any src->dst transfer. Only 2 of 32 complex_1 accounts have
  an outgoing transfer in their window. Many bindings therefore return
  empty or trivial results (tcr3: all -1). The ports were also validated against
  neo4j with richer, data-derived bindings (wide windows, high-degree accounts,
  thresholds > 0, the tcr8 threshold chain, tcr3 pairs whose filtered path is
  longer than the unfiltered one). All matched, apart from the engine notes below.
- Simple reads have no official parameters. They use the 5 accounts with the most
  transfers (in+out, out, or in, depending on the query) ordered by count desc, then
  id, with the window 2021-01-01..2022-01-01. Thresholds: tsr3 1e6, tsr4/tsr5 5e6
  (about the median amount).

## Engines

- duckpgq: mostly plain SQL. Ascending timestamps, threshold chains and trail
  checks on path edges cannot be written in duckpgq's path quantifiers. tcr8 edge
  identity uses `rowid`. tcr12 and tsr6 use GRAPH_TABLE.
- lance-csr tcr3: not expressible (stays an error). OPTIONAL MATCH cannot be the
  first clause. Its `shortestPath` applies the WHERE on relationships *after*
  choosing the path: for a pair where neo4j finds a 28-hop path inside the window,
  it returns no path.
- ladybug tcr3 / tcr11: depth limited to 30 (see above). Parameters inside list
  predicates hit an engine assertion, so tcr8 binds `$threshold` with WITH first.
- tcr3, every engine: as of this writing every engine mismatches. The neo4j
  reference returns 255 instead of -1: the Bolt client decodes negative TINY_INT
  values as unsigned. That is a harness bug; the query text is correct.

## Expected cost at SF1 (~10x SF0.1)

With official parameters, every query ran in <100 ms on neo4j at SF0.1. With
2.5-year windows from the highest-degree start nodes, the worst were tcr8 (0.7 s),
tcr5 (0.4 s) and tcr2 (0.25 s): 3-hop expansions whose cost grows with hub degree.
At SF1 these three, plus tcr1, are the ones to watch. They should stay well under
10 s with the official 1-2 month windows. Neo4j checks the window inside the
variable-length expand. tcr11 uses pruning BFS.
