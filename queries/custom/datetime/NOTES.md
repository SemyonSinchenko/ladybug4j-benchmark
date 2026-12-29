# custom/datetime: engine notes

| query | engine | status | reason |
|-------|--------|--------|--------|
| ts3 | lance-csr | not_implemented | no `date_trunc` / `datetime.truncate` (0.21 temporal functions: `date_part`, `to_epoch_ms`, `date`, `datetime`, `duration.inSeconds`) |
| ts6 | lance-csr | not_implemented | no epoch -> timestamp conversion |
| ts6 | relate, relate-bolt | error (engine's own) | Relate stores LocalDateTime: no `.epochMillis` on it, and `datetime({epochMillis: ...})` is "Not supported" |

Syntax-only ports (all validated against Neo4j at SF0.1):

- Ladybug (`*.ladybug.cypher`, also used by ladybug4j): `date_part(...)`, `date_trunc(...)`,
  `CAST(ts AS DATE)`, `DATE - DATE` (days), `INTERVAL('...')`, `epoch_ms(to_epoch_ms(ts) + n)`,
  `timestamp('...')` literals. Ladybug's `date_part('dayofweek')` is 0 = Sunday, mapped to ISO
  (`CASE WHEN dow = 0 THEN 7 ELSE dow END`); `date_part('week')` is the ISO week.
- duckpgq: `isodow`, `week` (ISO), `date_trunc`, `INTERVAL n DAY`, `epoch_ms(epoch_ms(ts) + n)`
  (BIGINT -> naive TIMESTAMP).
- lance-csr: `date_part` (incl. `isodow`, `week`), `date(ts)`, `DATE - DATE`. ts5 (intervals):
  lance-csr has no `duration`, so the interval arithmetic is done on `to_epoch_ms` with the
  intervals in milliseconds (12 h = 43200000, 90 days = 7776000000, ...). The timestamps are
  UTC, where a day is always 86400 s, so the predicates are identical.
- relate: ts5, ts7 compare with `localdatetime('...')` literals instead of `datetime('...Z')`:
  Relate stores the timestamps as LocalDateTime, and a LocalDateTime never compares equal or
  ordered to a DateTime (the default text silently returned 0 rows).

Known result differences (recorded as they are):

- ts2, ladybug4j (86912b8): its `date_part('dayofweek')` is 1 = Sunday (Ladybug: 0 = Sunday),
  so every day of week is shifted by one: mismatch.
- ts6, ladybug4j-bolt: error in the harness's Bolt client, not in the engine. The server sends the
  shifted timestamps as Bolt 5 `DateTime` (struct tag `I`, UTC), which the `lb4j_bolt` client
  (neo4rs) cannot decode ("UnknownType"). Embedded ladybug4j runs ts6 and validates.
