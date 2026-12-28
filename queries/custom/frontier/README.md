# custom/frontier

The same 2-hop KNOWS expansion (`a <> c`) from a growing set of start Persons, passed as one
list parameter (`a.id IN $personIds`): 1, 10, 100 and 1000 Persons. It shows how each engine
scales from a point lookup to a bulk expansion, where per-row index lookups stop paying off
against a scan or a hash join. Each query returns the number of paths and of distinct
Persons reached.

| id | start Persons |
|----|---------------|
| fr1 | 1 |
| fr10 | 10 |
| fr100 | 100 |
| fr1000 | 1000 (at SF0.1 that is most of the 1.4k Persons with a KNOWS edge) |

Bindings: 5 fixed pseudo-random samples of Persons with at least one KNOWS edge (rank
`(r * 7919 + k * 104729) mod 1000003` over the dense id rank `r`, binding `k` = 0..4), so the
samples are reproducible and differ per binding.
