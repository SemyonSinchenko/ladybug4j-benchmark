# custom/decimal

Exact DECIMAL arithmetic evaluated on every row of one large scan: all `Transfer` edges of the
temporal dataset (`amount DECIMAL(18,2)`; 1 M rows on `temporal-sf1`, 10 M on
`temporal-sf10`), aggregated to a few rows. No time predicate and no path: this is the
DECIMAL part of `custom/temporal` on its own, on the same data, so the two can be compared.

| id | what it isolates |
|----|------------------|
| dc1 | ladder 0: DECIMAL(18,2) -> integer cents, summed (the cost of reading and converting) |
| dc2 | add / subtract DECIMAL constants (scale 2) in a filter and in the aggregate |
| dc3 | multiply by a DECIMAL(5,4) rate (scale 6), exact micros per currency |
| dc4 | ladder: fee chain `(a * 1.08 - a * 0.015 + 25.00) * 0.97` (scale 7) in a filter and in the aggregate |
| dc5 | floor / ceil / abs / modulo on DECIMAL |
| dc6 | CASE banding by DECIMAL thresholds |

Every aggregate is a sum of exact integers (cents, micros, 1e-7 units) because Ladybug cannot
aggregate DECIMAL (`sum` / `min` / `max` reject it). Validation reference: ladybug (Neo4j and
Relate have no DECIMAL type and do not load the temporal dataset: not implemented).
See NOTES.md for the ports.
