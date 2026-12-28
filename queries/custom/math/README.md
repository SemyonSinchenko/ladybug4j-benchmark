# custom/math

Arithmetic on doubles (and DECIMAL where an engine has it) in filters and aggregates.
m1-m4 run on `snb` (Message.length, ~320 k Messages at SF0.1), m5-m6 on `finbench`
(TRANSFER.amount doubles with 2 decimals) - run them with `-d finbench-sf<x>`.

| id | dataset | what it isolates |
|----|---------|------------------|
| m1 | snb | basic + - * / % (int and double division) in a filter and in aggregates |
| m2 | snb | floor / ceil / round / abs / sqrt aggregated per creator gender |
| m3 | snb | transcendental: ln, log10, exp, `^`, sin, cos, atan2 per creator browser |
| m4 | snb | math in a join predicate across the pattern (`abs(c.length - m.length) <= sqrt(m.length) * 2`) |
| m5 | finbench | double ratio band filter on 2-hop TRANSFER chains, ratio / fee / max-drop aggregates |
| m6 | finbench | DECIMAL(18,2) exact arithmetic in the same kind of band filter (ladybug, duckpgq only) |
| m7 | snb | ladder 0/3: one multiplication per Comment -> creator row (baseline) |
| m8 | snb | ladder 1/3: degree-10 polynomial (Horner, 20 chained double ops) |
| m9 | snb | ladder 2/3: branchy mixed int/double chains (CASE, %, /) over three inputs |
| m10 | snb | ladder 3/3: chained DECIMAL(18,4) arithmetic in a filter (ladybug, duckpgq only) |

m7-m10 form an *expression ladder* (as b6-b9 in custom/boolean): same pattern
(`Comment -HAS_CREATOR-> Person`), same inputs, only the arithmetic grows, so `m8..m10 minus
m7` is the cost of expression evaluation (interpreted vs. code-generated). Integer sums are
multiplied by `1.0` so no engine returns a 128-bit integer.

Float results are compared to 9 significant digits; aggregates were chosen to be
numerically stable (no catastrophic cancellation, no rounding at .5 boundaries of computed
values). See NOTES.md for engine gaps and the DECIMAL reference rule.
