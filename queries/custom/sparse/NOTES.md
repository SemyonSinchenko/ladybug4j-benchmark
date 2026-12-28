# custom/sparse: achieved selectivity (snb-sf0.1)

Filtered table size: 324 221 Messages (Post + Comment) for p1-p4, 135 045 LIKES edges for
p5-p8. Unfiltered pattern: ~6.4 M paths. Per binding (5 windows at the 10/30/50/70/85 %
rank positions):

| id | filtered rows per window | selectivity | paths per binding (b0..b4) |
|----|--------------------------|-------------|----------------------------|
| p1 | 32 423 | 10.000 % | 504535, 661496, 757314, 772990, 678772 |
| p2 | 3 243 | 1.000 % | 44663, 53349, 78651, 56929, 82349 |
| p3 | 325 | 0.100 % | 2923, 6166, 3482, 11263, 8991 |
| p4 | 33 | 0.010 % | 0, 974, 17, 55, 1592 |
| p5 | 13 505 | 10.000 % | 690137, 695085, 621092, 575442, 544790 |
| p6 | 1 351 | 1.000 % | 67710, 76098, 69249, 62979, 55727 |
| p7 | 134-136 | 0.099-0.101 % | 8113, 7879, 6612, 5950, 4969 |
| p8 | 14 | 0.010 % | 615, 913, 860, 743, 703 |

The vertex filter selects Messages, but only liked Messages contribute paths, so the
path fraction for p1-p4 is lower than the vertex selectivity (p4 b0 has no liked Message
in its window; that is still a valid, very sparse case). The thresholds are recomputed per
scale factor by the params SQL, so the selectivity holds at every SF.

All engines run all queries. Neo4j's latency is flat across p5-p8 (~1 s at SF0.1): it
applies the LIKES-edge filter after expanding instead of starting from the edge. Relate
takes 7-15 s at SF0.1 on p5-p8 and will likely time out at SF1.
