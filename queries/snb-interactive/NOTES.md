# SNB Interactive (v2) read queries: notes

## Parameters

**These are NOT official LDBC parameters.** No pre-generated Interactive parameters exist for
the data sets used here, so each `<id>.toml` derives 5 deterministic bindings with DuckDB over
the canonical parquet files (no `random()`; every choice is ordered by a key). Column names
equal the official `$parameter` names. Dates are TIMESTAMPs at midnight UTC.

Common building blocks:
- *hub persons*: persons ranked by KNOWS degree (undirected) descending, then id ascending;
  binding `i` (1..5) uses the hub of rank `i`.
- *2-hop friends* of a person: persons within 1..2 KNOWS hops, excluding the person.
- *far pairs*: BFS (≤ 10 hops) from the 50 lowest-id persons with KNOWS degree 1; `D` = the
  largest distance found; pairs `(s < n)` at distance `D, D-1, D-2, D-3` ordered by `(s, n)`.

| query | selection rule |
|-------|----------------|
| ic1  | hub `i`; `firstName` = the `i`-th most frequent first name (by distinct persons, ties by name) among persons reachable in exactly 2 or 3 hops (walks), excluding the hub |
| ic2  | hub `i`; `maxDate` = 2011-06-01 + 90·i days |
| ic3  | hub `i`; window `startDate` = 2010-06-01 + 60·i days, `endDate` = start + 365 days; (`countryX`, `countryY`) = the country pair (by id) with the most 2-hop friends that created messages in both countries within the window, counting only messages located outside the friend's home country |
| ic4  | hub `i`; `startDate` = 2011-01-01 + 90·i days, `endDate` = start + 30 days |
| ic5  | hub `i`; `minDate` = 2012-09-01 − 60·i days |
| ic6  | hub `i`; `tagName` = most frequent tag on posts of the hub's direct friends (ties by tag id) |
| ic7, ic8 | hub `i` |
| ic9  | hub `i`; `maxDate` = 2011-06-01 + 90·i days |
| ic10 | hub `i`; `month` = (5·i mod 12) + 1 |
| ic11 | hub `i`; `countryName` = most frequent company country among the 2-hop friends' WORK_AT edges (ties by country id); `workFromYear` = 2008 + i |
| ic12 | hub `i`; `tagClassName` = the `i`-th TagClass by number of tags directly of that type (ties by name) |
| ic13 | first far pair at distances `D, D-1, D-2, D-3` (SF0.1: 5, 4, 3, 2), plus (hub 1, lowest-id person without KNOWS edges) = unreachable pair |
| ic14 | first far pair at distances `D, D-1, D-2, D-3`, plus the second pair at distance `D` |
| is1–is3 | hub `i` |
| is4–is7 | the 3 Posts and 2 Comments with the most direct replies (ties by id) |

## Query semantics

- **ic14** is not the Interactive v2 query. v2 IC14 (cheapest path in the reply-interaction
  graph, weight `max(round(40 - sqrt(n)), 1)`) is implemented upstream only via Neo4j GDS
  (`gds.shortestPath.dijkstra`), which Neo4j Community does not ship, and no engine here has a
  weighted shortest path over a computed weight. `ic14` implements the **Interactive v1**
  definition instead: all unweighted shortest KNOWS paths between the two persons, each with
  weight = Σ over consecutive pairs of (1.0 × Comments of one replying to a Post of the other +
  0.5 × Comments of one replying to a Comment of the other, both directions). Output:
  `personIdsInPath` (ids from person1 to person2), `pathWeight`.
- **ic13**: the official Neo4j text returns **no row** (not `-1`) for an unreachable pair,
  because the `shortestPath` in `MATCH` filters the row out. That is the reference behaviour;
  all ports return 0 rows as well (binding 5 tests this).
- **ic1 / ic12**: list-valued columns are sorted (`coll.sort`) so all engines can produce the
  same list order (see NOTICE.md).

## Cost at larger scale

All queries run well under 1 s on Neo4j at SF0.1 (shared dev box). Neo4j at SF1 has not been
measured (no SF1 build yet). Expected heaviest at SF1, because the hub persons'
2-hop neighbourhoods grow super-linearly: **ic5** (0.6–0.8 s at SF0.1; 2-hop friends ×
forum memberships × posts, the classic worst case of Interactive), **ic3**, **ic9**, **ic12**
(variable-length TagClass hierarchy) and **ic14** (number of shortest paths can grow
combinatorially for distant pairs). These should be re-checked against the ~10 s budget once
SF1 is built; if needed, use lower-ranked hub persons.

## Engine ports

No engine × query combination is unsupported: every port returns the reference result on
SF0.1.

- **relate**: default texts everywhere except `ic13.relate.cypher`. The person lookups and
  `shortestPath` are split into two `MATCH` clauses, because relate evaluates `shortestPath`
  before the second node's property filter in a single `MATCH`
  (`ShortestPathCommonEndNodes` error).
- **ladybug** (Kuzu dialect): defaults for ic5, ic6, is1, is2. The overrides change
  `:Message` to `:Post:Comment` and drop `toInteger(id)` (ids are already INT64).
  They also split chained comparisons and use `coll.sort` → `list_sort`. Shortest paths become
  `* SHORTEST 1..30` / `* ALL SHORTEST 1..30` (the bound cannot change results; KNOWS diameter ≈ 5).
  Other ladybug changes:
  - ic1 sorts the `[name, year, place]` entries as `\u0001`-joined strings, because `list_sort`
    rejects nested lists, then splits them back.
  - ic7 replaces `head(collect(map))` by an equivalent arg-max (latest like, then lowest
    message id).
  - ic10 uses `date_part` and `EXISTS {}`.
  - ic14 rebuilds the id list as `[p1] + nodes + [p2]`, because ladybug `nodes(p)` holds only
    the inner nodes.
  - `REPLY_OF*0..` (is2, is6) is capped by ladybug at 30 hops; no deeper reply chain exists.
- **lance-csr**: every query has an override, because the parser rejects `//` and `/* */`
  comments. ic4, ic5, ic6, ic10, ic13, is1 and is3 are just the default without comments.
  The others change:
  - `:Message` → `:Post:Comment` and `not(...)` → `NOT ...` / `NOT EXISTS {}`;
  - ic3 adds node labels (planner limit of 64 label/type combinations);
  - ic7 computes the latency via `to_epoch_ms`;
  - ic1 and ic12 have no list sort function, so they `ORDER BY` before `collect` (standard
    Cypher idiom; relies on collect keeping input order);
  - ic12 aggregates per friend first, then re-collects sorted names;
  - ic14 avoids `relationships()`, maps, label tests and `COUNT {}`;
  - is2 re-matches the message by id before the variable-length `REPLY_OF`;
  - is7 uses `EXISTS {}` for the KNOWS flag.
- **duckpgq**: plain SQL for most queries.
  - ic13 uses SQL/PGQ `ANY SHORTEST` + `path_length`.
  - ic14 takes the distance from PGQ `ANY SHORTEST`, then enumerates all shortest paths in SQL,
    because there is no `ALL SHORTEST` in this duckpgq version.
  - ic12, is2 and is6 use recursive CTEs (TagClass hierarchy, REPLY_OF chains).
  - The `Message` union table has no `imageFile`, so content coalescing reads `Post` / `Comment`.

## Harness issues found while adding this group (both fixed by the coordinator)

- Neo4j loader stored `id` as STRING (`neo4j-admin import` default), so `{id: $personId}` with
  integer parameters matched nothing.
- `lb4j_bolt` (neo4rs 0.8.1) decoded Bolt TINY_INT −16..−1 as 240..255, which corrupted the IC10
  reference (`commonInterestScore`).
