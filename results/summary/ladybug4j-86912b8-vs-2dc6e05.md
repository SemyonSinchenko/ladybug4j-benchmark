
## lsqb  (aws-all2-lsqb -> aws-all4-lsqb)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| lsqb-sf0.1 | lsqb | 0.99× (9) | 1.02× (9) | 0.98× (9) |
| lsqb-sf1 | lsqb | 1.01× (9) | 1.01× (9) | 0.99× (9) |
| **all** | | **1.00×** (18) | **1.01×** (18) | **0.99×** (18) |

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| lsqb-sf0.1 | ladybug4j | lsqb/q2 | 20.0 | 23.1 | 0.86× |
| lsqb-sf0.1 | ladybug4j-bolt | lsqb/q2 | 21.4 | 24.0 | 0.89× |
| lsqb-sf0.1 | ladybug4j-bolt | lsqb/q5 | 31.1 | 34.8 | 0.90× |

## snb+finbench+custom  (aws-all3-main -> aws-all4-main)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| finbench-sf0.1 | custom/math | 1.17× (2) | 1.22× (2) | 1.10× (2) |
| finbench-sf0.1 | finbench | 1.20× (18) | 1.06× (18) | 1.15× (18) |
| finbench-sf1 | custom/math | 1.01× (2) | 1.04× (2) | 1.02× (2) |
| finbench-sf1 | finbench | 1.12× (18) | 1.06× (18) | 1.03× (18) |
| snb-sf0.1 | custom/boolean | 1.05× (9) | 1.09× (9) | 1.09× (9) |
| snb-sf0.1 | custom/cycles | 0.20× (4) | 0.20× (4) | 0.20× (4) |
| snb-sf0.1 | custom/degrees | 1.07× (5) | 0.99× (5) | 1.04× (5) |
| snb-sf0.1 | custom/extend | 1.07× (5) | 1.15× (5) | 1.19× (5) |
| snb-sf0.1 | custom/factorization | 1.14× (7) | 1.17× (7) | 1.00× (7) |
| snb-sf0.1 | custom/fanout | 1.02× (5) | 1.04× (5) | 0.86× (5) |
| snb-sf0.1 | custom/frontier | 1.20× (4) | 1.14× (4) | 1.20× (4) |
| snb-sf0.1 | custom/histogram | 1.01× (6) | 1.13× (6) | 1.10× (6) |
| snb-sf0.1 | custom/math | 1.04× (8) | 1.02× (8) | 1.21× (8) |
| snb-sf0.1 | custom/sparse | 0.94× (8) | 1.02× (8) | 1.01× (8) |
| snb-sf0.1 | custom/strings | 1.01× (6) | 0.78× (6) | 1.17× (6) |
| snb-sf0.1 | custom/triangles | 0.99× (5) | 0.93× (5) | 1.02× (5) |
| snb-sf0.1 | snb-interactive | 2.04× (21) | 1.97× (21) | 1.94× (20) |
| snb-sf1 | custom/boolean | 1.13× (9) | 1.24× (9) | 1.25× (9) |
| snb-sf1 | custom/cycles | 0.19× (4) | 0.19× (4) | 0.20× (4) |
| snb-sf1 | custom/degrees | 1.07× (5) | 1.09× (5) | 1.09× (5) |
| snb-sf1 | custom/extend | 1.12× (5) | 1.08× (5) | 1.32× (5) |
| snb-sf1 | custom/factorization | 1.04× (7) | 1.57× (7) | 1.41× (7) |
| snb-sf1 | custom/fanout | 0.95× (5) | 1.02× (5) | 0.98× (5) |
| snb-sf1 | custom/frontier | 1.20× (4) | 1.24× (4) | 1.07× (4) |
| snb-sf1 | custom/histogram | 1.01× (6) | 1.04× (6) | 1.05× (6) |
| snb-sf1 | custom/math | 0.99× (8) | 1.00× (8) | 0.99× (8) |
| snb-sf1 | custom/sparse | 1.00× (8) | 1.02× (8) | 1.02× (8) |
| snb-sf1 | custom/strings | 1.01× (6) | 1.01× (6) | 1.00× (6) |
| snb-sf1 | custom/triangles | 1.00× (5) | 0.99× (5) | 1.06× (5) |
| snb-sf1 | snb-interactive | 2.43× (21) | 2.42× (21) | 2.30× (20) |
| **all** | | **1.15×** (226) | **1.15×** (226) | **1.16×** (224) |

Status changes:
- snb-sf0.1 ladybug4j-bolt snb-interactive/ic12: ok -> error
- snb-sf1 ladybug4j-bolt snb-interactive/ic12: ok -> error

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf1 | ladybug4j | custom/cycles/c3 | 28.0 | 621.6 | 0.04× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c3 | 28.3 | 610.8 | 0.05× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c3 | 29.2 | 623.4 | 0.05× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c2 | 37.9 | 607.6 | 0.06× |
| snb-sf1 | ladybug4j | custom/cycles/c2 | 38.1 | 606.9 | 0.06× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c2 | 39.3 | 598.4 | 0.07× |
| snb-sf0.1 | ladybug4j | custom/cycles/c3 | 16.7 | 190.7 | 0.09× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c3 | 15.8 | 180.2 | 0.09× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c3 | 16.1 | 178.4 | 0.09× |
| snb-sf0.1 | ladybug4j | custom/cycles/c2 | 18.8 | 141.1 | 0.13× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c2 | 19.6 | 142.3 | 0.14× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c2 | 20.3 | 142.1 | 0.14× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c4 | 1083.0 | 4771.7 | 0.23× |
| snb-sf1 | ladybug4j | custom/cycles/c4 | 1083.9 | 4760.6 | 0.23× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c4 | 1158.2 | 4729.1 | 0.24× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c1 | 224.8 | 907.8 | 0.25× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c1 | 245.0 | 923.0 | 0.27× |
| snb-sf0.1 | ladybug4j | custom/cycles/c1 | 255.2 | 905.8 | 0.28× |
| snb-sf0.1 | ladybug4j-bolt | custom/factorization/fz3 | 13.6 | 47.6 | 0.29× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s6 | 3.9 | 11.5 | 0.33× |
| snb-sf0.1 | ladybug4j-bolt | custom/fanout/f4 | 2.7 | 7.0 | 0.39× |
| snb-sf0.1 | ladybug4j | custom/cycles/c4 | 50.7 | 103.4 | 0.49× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c4 | 51.0 | 100.7 | 0.51× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c4 | 52.9 | 100.6 | 0.53× |
| snb-sf0.1 | ladybug4j-eager | custom/degrees/d1 | 6.9 | 12.0 | 0.58× |
| snb-sf0.1 | ladybug4j-eager | custom/factorization/fz7 | 1.0 | 1.8 | 0.59× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr7 | 1.0 | 1.5 | 0.64× |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr11 | 2.0 | 3.1 | 0.65× |
| finbench-sf1 | ladybug4j-eager | finbench/tcr7 | 0.9 | 1.3 | 0.65× |
| finbench-sf0.1 | ladybug4j | finbench/tcr1 | 8.6 | 13.1 | 0.66× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s3 | 44.8 | 64.6 | 0.69× |
| snb-sf1 | ladybug4j | custom/factorization/fz3 | 12.2 | 17.1 | 0.71× |
| finbench-sf0.1 | ladybug4j | finbench/tcr10 | 2.0 | 2.8 | 0.71× |
| snb-sf0.1 | ladybug4j | custom/strings/s3 | 41.5 | 58.1 | 0.71× |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b4 | 44.1 | 60.9 | 0.72× |
| snb-sf1 | ladybug4j | custom/factorization/fz1 | 73.7 | 100.2 | 0.74× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s2 | 8.0 | 10.5 | 0.76× |
| snb-sf0.1 | ladybug4j | custom/sparse/p4 | 0.9 | 1.1 | 0.77× |
| snb-sf0.1 | ladybug4j | custom/sparse/p3 | 1.1 | 1.4 | 0.79× |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic11 | 3.0 | 3.8 | 0.79× |
| snb-sf0.1 | ladybug4j | custom/histogram/h6 | 3.3 | 4.2 | 0.79× |
| finbench-sf0.1 | ladybug4j | finbench/tsr1 | 1.6 | 2.0 | 0.80× |
| snb-sf1 | ladybug4j-eager | snb-interactive/is6 | 3.1 | 3.9 | 0.80× |
| snb-sf0.1 | ladybug4j-eager | snb-interactive/is7 | 1.8 | 2.2 | 0.80× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz7 | 1.6 | 2.0 | 0.80× |
| snb-sf0.1 | ladybug4j-eager | custom/triangles/t3 | 19.0 | 23.4 | 0.81× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz1 | 24.9 | 30.6 | 0.81× |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s3 | 46.4 | 57.0 | 0.82× |
| finbench-sf1 | ladybug4j-eager | finbench/tcr1 | 6.4 | 7.8 | 0.82× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr6 | 3.4 | 4.1 | 0.82× |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s1 | 6.1 | 7.3 | 0.83× |
| snb-sf0.1 | ladybug4j | custom/extend/e2 | 2.7 | 3.3 | 0.83× |
| snb-sf0.1 | ladybug4j-eager | custom/math/m10 | 7.3 | 8.7 | 0.85× |
| finbench-sf1 | ladybug4j | finbench/tsr1 | 1.4 | 1.7 | 0.85× |
| snb-sf0.1 | ladybug4j | snb-interactive/is3 | 1.1 | 1.2 | 0.85× |
| snb-sf0.1 | ladybug4j-bolt | custom/factorization/fz7 | 1.0 | 1.2 | 0.86× |
| snb-sf0.1 | ladybug4j-bolt | custom/histogram/h6 | 3.6 | 4.2 | 0.86× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr4 | 2.1 | 2.4 | 0.86× |
| snb-sf1 | ladybug4j-eager | snb-interactive/is7 | 2.2 | 2.6 | 0.87× |
| snb-sf0.1 | ladybug4j-bolt | custom/sparse/p6 | 1.0 | 1.2 | 0.87× |
| snb-sf1 | ladybug4j-bolt | custom/strings/s5 | 27.7 | 31.8 | 0.87× |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b6 | 2.3 | 2.6 | 0.87× |
| snb-sf0.1 | ladybug4j | custom/triangles/t3 | 19.9 | 22.6 | 0.88× |
| snb-sf1 | ladybug4j-eager | custom/extend/e1 | 1.4 | 1.6 | 0.88× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz3 | 1.8 | 2.1 | 0.89× |
| snb-sf1 | ladybug4j-eager | custom/strings/s6 | 15.1 | 16.9 | 0.90× |
| finbench-sf1 | ladybug4j-eager | finbench/tsr4 | 0.7 | 0.7 | 0.90× |
| snb-sf1 | ladybug4j | custom/fanout/f2 | 35.9 | 39.9 | 0.90× |

## snb-bi  (aws-all2-bi -> aws-all4-bi)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | snb-bi | 1.65× (16) | 1.66× (15) | 1.56× (14) |
| snb-sf1 | snb-bi | 1.71× (16) | 1.61× (15) | 1.62× (14) |
| **all** | | **1.68×** (32) | **1.63×** (30) | **1.59×** (28) |

Status changes:
- snb-sf0.1 ladybug4j snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-bolt snb-bi/bi1: ok -> error
- snb-sf0.1 ladybug4j-bolt snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-eager snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-eager snb-bi/bi4: error -> ok
- snb-sf1 ladybug4j snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-bolt snb-bi/bi1: ok -> error
- snb-sf1 ladybug4j-bolt snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-eager snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-eager snb-bi/bi4: error -> ok

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf0.1 | ladybug4j | snb-bi/bi1 | 8.0 | 11.9 | 0.67× |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi10 | 7.8 | 11.1 | 0.70× |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi10 | 25.8 | 32.4 | 0.79× |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi7 | 6.1 | 7.6 | 0.80× |
| snb-sf1 | ladybug4j-eager | snb-bi/bi1 | 9.5 | 11.4 | 0.84× |
| snb-sf1 | ladybug4j | snb-bi/bi1 | 10.0 | 11.4 | 0.87× |
| snb-sf1 | ladybug4j | snb-bi/bi2 | 22.4 | 25.2 | 0.89× |
| snb-sf0.1 | ladybug4j | snb-bi/bi7 | 5.7 | 6.4 | 0.89× |

## temporal  (aws-all2-temporal -> aws-all4-temporal)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| temporal-sf1 | custom/temporal | 1.00× (52) | 0.97× (52) | 0.98× (52) |
| temporal-sf10 | custom/temporal | 1.02× (52) | 1.01× (52) | 1.04× (52) |
| **all** | | **1.01×** (104) | **0.99×** (104) | **1.01×** (104) |

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| temporal-sf1 | ladybug4j-eager | custom/temporal/a05 | 5.4 | 17.1 | 0.32× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a11 | 3.8 | 8.8 | 0.44× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a07 | 5.8 | 11.0 | 0.53× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a11 | 4.4 | 8.2 | 0.54× |
| temporal-sf1 | ladybug4j | custom/temporal/b01 | 11.5 | 16.0 | 0.72× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a01 | 9.9 | 13.5 | 0.73× |
| temporal-sf1 | ladybug4j | custom/temporal/a02 | 5.7 | 7.4 | 0.77× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a04 | 8.2 | 10.3 | 0.80× |
| temporal-sf1 | ladybug4j | custom/temporal/a03 | 12.5 | 15.3 | 0.82× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a02_ctl | 7.6 | 9.2 | 0.82× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a04_ctl | 7.5 | 9.1 | 0.83× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a12 | 1.5 | 1.7 | 0.87× |
| temporal-sf1 | ladybug4j | custom/temporal/a15_ctl | 8.1 | 9.2 | 0.88× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a15_ctl | 7.7 | 8.7 | 0.88× |
| temporal-sf10 | ladybug4j | custom/temporal/a15 | 12.9 | 14.5 | 0.89× |
| temporal-sf10 | ladybug4j-eager | custom/temporal/a05 | 22.5 | 25.2 | 0.89× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/b01 | 10.5 | 11.8 | 0.89× |
| temporal-sf10 | ladybug4j | custom/temporal/a12 | 8.5 | 9.4 | 0.90× |
| temporal-sf1 | ladybug4j | custom/temporal/a06 | 14.4 | 16.1 | 0.90× |

## spill  (aws-all2-spill -> aws-all4-spill)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | spill | 0.99× (8) | 1.03× (8) | 0.96× (8) |
| **all** | | **0.99×** (8) | **1.03×** (8) | **0.96×** (8) |

Status changes:
- snb-sf1 ladybug4j spill/planner/pl2: ok -> oom
- snb-sf1 ladybug4j spill/sort/so2: oom -> error
- snb-sf1 ladybug4j-eager spill/planner/pl2: ok -> oom
- snb-sf1 ladybug4j-eager spill/sort/so1: oom -> error

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf0.1 | ladybug4j-bolt | spill/join/j2 | 116.7 | 137.5 | 0.85× |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j1 | 153.3 | 178.3 | 0.86× |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl1 | 108.0 | 121.9 | 0.89× |
| snb-sf0.1 | ladybug4j-eager | spill/planner/pl2 | 32.3 | 36.2 | 0.89× |

## lsqb  (aws-all2-lsqb -> aws-all4-lsqb)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| lsqb-sf0.1 | lsqb | 0.99× (9) | 1.02× (9) | 0.98× (9) |
| lsqb-sf1 | lsqb | 1.01× (9) | 1.01× (9) | 0.99× (9) |
| **all** | | **1.00×** (18) | **1.01×** (18) | **0.99×** (18) |

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| lsqb-sf0.1 | ladybug4j | lsqb/q2 | 20.0 | 23.1 | 0.86× |
| lsqb-sf0.1 | ladybug4j-bolt | lsqb/q2 | 21.4 | 24.0 | 0.89× |
| lsqb-sf0.1 | ladybug4j-bolt | lsqb/q5 | 31.1 | 34.8 | 0.90× |

## snb+finbench+custom  (aws-all3-main -> aws-all4-main)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| finbench-sf0.1 | custom/math | 1.17× (2) | 1.22× (2) | 1.10× (2) |
| finbench-sf0.1 | finbench | 1.20× (18) | 1.06× (18) | 1.15× (18) |
| finbench-sf1 | custom/math | 1.01× (2) | 1.04× (2) | 1.02× (2) |
| finbench-sf1 | finbench | 1.12× (18) | 1.06× (18) | 1.03× (18) |
| snb-sf0.1 | custom/boolean | 1.05× (9) | 1.09× (9) | 1.09× (9) |
| snb-sf0.1 | custom/cycles | 0.20× (4) | 0.20× (4) | 0.20× (4) |
| snb-sf0.1 | custom/degrees | 1.07× (5) | 0.99× (5) | 1.04× (5) |
| snb-sf0.1 | custom/extend | 1.07× (5) | 1.15× (5) | 1.19× (5) |
| snb-sf0.1 | custom/factorization | 1.14× (7) | 1.17× (7) | 1.00× (7) |
| snb-sf0.1 | custom/fanout | 1.02× (5) | 1.04× (5) | 0.86× (5) |
| snb-sf0.1 | custom/frontier | 1.20× (4) | 1.14× (4) | 1.20× (4) |
| snb-sf0.1 | custom/histogram | 1.01× (6) | 1.13× (6) | 1.10× (6) |
| snb-sf0.1 | custom/math | 1.04× (8) | 1.02× (8) | 1.21× (8) |
| snb-sf0.1 | custom/sparse | 0.94× (8) | 1.02× (8) | 1.01× (8) |
| snb-sf0.1 | custom/strings | 1.01× (6) | 0.78× (6) | 1.17× (6) |
| snb-sf0.1 | custom/triangles | 0.99× (5) | 0.93× (5) | 1.02× (5) |
| snb-sf0.1 | snb-interactive | 2.04× (21) | 1.97× (21) | 1.94× (20) |
| snb-sf1 | custom/boolean | 1.13× (9) | 1.24× (9) | 1.25× (9) |
| snb-sf1 | custom/cycles | 0.19× (4) | 0.19× (4) | 0.20× (4) |
| snb-sf1 | custom/degrees | 1.07× (5) | 1.09× (5) | 1.09× (5) |
| snb-sf1 | custom/extend | 1.12× (5) | 1.08× (5) | 1.32× (5) |
| snb-sf1 | custom/factorization | 1.04× (7) | 1.57× (7) | 1.41× (7) |
| snb-sf1 | custom/fanout | 0.95× (5) | 1.02× (5) | 0.98× (5) |
| snb-sf1 | custom/frontier | 1.20× (4) | 1.24× (4) | 1.07× (4) |
| snb-sf1 | custom/histogram | 1.01× (6) | 1.04× (6) | 1.05× (6) |
| snb-sf1 | custom/math | 0.99× (8) | 1.00× (8) | 0.99× (8) |
| snb-sf1 | custom/sparse | 1.00× (8) | 1.02× (8) | 1.02× (8) |
| snb-sf1 | custom/strings | 1.01× (6) | 1.01× (6) | 1.00× (6) |
| snb-sf1 | custom/triangles | 1.00× (5) | 0.99× (5) | 1.06× (5) |
| snb-sf1 | snb-interactive | 2.43× (21) | 2.42× (21) | 2.30× (20) |
| **all** | | **1.15×** (226) | **1.15×** (226) | **1.16×** (224) |

Status changes:
- snb-sf0.1 ladybug4j-bolt snb-interactive/ic12: ok -> error
- snb-sf1 ladybug4j-bolt snb-interactive/ic12: ok -> error

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf1 | ladybug4j | custom/cycles/c3 | 28.0 | 621.6 | 0.04× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c3 | 28.3 | 610.8 | 0.05× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c3 | 29.2 | 623.4 | 0.05× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c2 | 37.9 | 607.6 | 0.06× |
| snb-sf1 | ladybug4j | custom/cycles/c2 | 38.1 | 606.9 | 0.06× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c2 | 39.3 | 598.4 | 0.07× |
| snb-sf0.1 | ladybug4j | custom/cycles/c3 | 16.7 | 190.7 | 0.09× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c3 | 15.8 | 180.2 | 0.09× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c3 | 16.1 | 178.4 | 0.09× |
| snb-sf0.1 | ladybug4j | custom/cycles/c2 | 18.8 | 141.1 | 0.13× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c2 | 19.6 | 142.3 | 0.14× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c2 | 20.3 | 142.1 | 0.14× |
| snb-sf1 | ladybug4j-eager | custom/cycles/c4 | 1083.0 | 4771.7 | 0.23× |
| snb-sf1 | ladybug4j | custom/cycles/c4 | 1083.9 | 4760.6 | 0.23× |
| snb-sf1 | ladybug4j-bolt | custom/cycles/c4 | 1158.2 | 4729.1 | 0.24× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c1 | 224.8 | 907.8 | 0.25× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c1 | 245.0 | 923.0 | 0.27× |
| snb-sf0.1 | ladybug4j | custom/cycles/c1 | 255.2 | 905.8 | 0.28× |
| snb-sf0.1 | ladybug4j-bolt | custom/factorization/fz3 | 13.6 | 47.6 | 0.29× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s6 | 3.9 | 11.5 | 0.33× |
| snb-sf0.1 | ladybug4j-bolt | custom/fanout/f4 | 2.7 | 7.0 | 0.39× |
| snb-sf0.1 | ladybug4j | custom/cycles/c4 | 50.7 | 103.4 | 0.49× |
| snb-sf0.1 | ladybug4j-bolt | custom/cycles/c4 | 51.0 | 100.7 | 0.51× |
| snb-sf0.1 | ladybug4j-eager | custom/cycles/c4 | 52.9 | 100.6 | 0.53× |
| snb-sf0.1 | ladybug4j-eager | custom/degrees/d1 | 6.9 | 12.0 | 0.58× |
| snb-sf0.1 | ladybug4j-eager | custom/factorization/fz7 | 1.0 | 1.8 | 0.59× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr7 | 1.0 | 1.5 | 0.64× |
| finbench-sf1 | ladybug4j-bolt | finbench/tcr11 | 2.0 | 3.1 | 0.65× |
| finbench-sf1 | ladybug4j-eager | finbench/tcr7 | 0.9 | 1.3 | 0.65× |
| finbench-sf0.1 | ladybug4j | finbench/tcr1 | 8.6 | 13.1 | 0.66× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s3 | 44.8 | 64.6 | 0.69× |
| snb-sf1 | ladybug4j | custom/factorization/fz3 | 12.2 | 17.1 | 0.71× |
| finbench-sf0.1 | ladybug4j | finbench/tcr10 | 2.0 | 2.8 | 0.71× |
| snb-sf0.1 | ladybug4j | custom/strings/s3 | 41.5 | 58.1 | 0.71× |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b4 | 44.1 | 60.9 | 0.72× |
| snb-sf1 | ladybug4j | custom/factorization/fz1 | 73.7 | 100.2 | 0.74× |
| snb-sf0.1 | ladybug4j-eager | custom/strings/s2 | 8.0 | 10.5 | 0.76× |
| snb-sf0.1 | ladybug4j | custom/sparse/p4 | 0.9 | 1.1 | 0.77× |
| snb-sf0.1 | ladybug4j | custom/sparse/p3 | 1.1 | 1.4 | 0.79× |
| snb-sf0.1 | ladybug4j-bolt | snb-interactive/ic11 | 3.0 | 3.8 | 0.79× |
| snb-sf0.1 | ladybug4j | custom/histogram/h6 | 3.3 | 4.2 | 0.79× |
| finbench-sf0.1 | ladybug4j | finbench/tsr1 | 1.6 | 2.0 | 0.80× |
| snb-sf1 | ladybug4j-eager | snb-interactive/is6 | 3.1 | 3.9 | 0.80× |
| snb-sf0.1 | ladybug4j-eager | snb-interactive/is7 | 1.8 | 2.2 | 0.80× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz7 | 1.6 | 2.0 | 0.80× |
| snb-sf0.1 | ladybug4j-eager | custom/triangles/t3 | 19.0 | 23.4 | 0.81× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz1 | 24.9 | 30.6 | 0.81× |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s3 | 46.4 | 57.0 | 0.82× |
| finbench-sf1 | ladybug4j-eager | finbench/tcr1 | 6.4 | 7.8 | 0.82× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr6 | 3.4 | 4.1 | 0.82× |
| snb-sf0.1 | ladybug4j-bolt | custom/strings/s1 | 6.1 | 7.3 | 0.83× |
| snb-sf0.1 | ladybug4j | custom/extend/e2 | 2.7 | 3.3 | 0.83× |
| snb-sf0.1 | ladybug4j-eager | custom/math/m10 | 7.3 | 8.7 | 0.85× |
| finbench-sf1 | ladybug4j | finbench/tsr1 | 1.4 | 1.7 | 0.85× |
| snb-sf0.1 | ladybug4j | snb-interactive/is3 | 1.1 | 1.2 | 0.85× |
| snb-sf0.1 | ladybug4j-bolt | custom/factorization/fz7 | 1.0 | 1.2 | 0.86× |
| snb-sf0.1 | ladybug4j-bolt | custom/histogram/h6 | 3.6 | 4.2 | 0.86× |
| finbench-sf0.1 | ladybug4j-eager | finbench/tcr4 | 2.1 | 2.4 | 0.86× |
| snb-sf1 | ladybug4j-eager | snb-interactive/is7 | 2.2 | 2.6 | 0.87× |
| snb-sf0.1 | ladybug4j-bolt | custom/sparse/p6 | 1.0 | 1.2 | 0.87× |
| snb-sf1 | ladybug4j-bolt | custom/strings/s5 | 27.7 | 31.8 | 0.87× |
| snb-sf0.1 | ladybug4j-bolt | custom/boolean/b6 | 2.3 | 2.6 | 0.87× |
| snb-sf0.1 | ladybug4j | custom/triangles/t3 | 19.9 | 22.6 | 0.88× |
| snb-sf1 | ladybug4j-eager | custom/extend/e1 | 1.4 | 1.6 | 0.88× |
| snb-sf0.1 | ladybug4j | custom/factorization/fz3 | 1.8 | 2.1 | 0.89× |
| snb-sf1 | ladybug4j-eager | custom/strings/s6 | 15.1 | 16.9 | 0.90× |
| finbench-sf1 | ladybug4j-eager | finbench/tsr4 | 0.7 | 0.7 | 0.90× |
| snb-sf1 | ladybug4j | custom/fanout/f2 | 35.9 | 39.9 | 0.90× |

## snb-bi  (aws-all2-bi -> aws-all4-bi)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | snb-bi | 1.65× (16) | 1.66× (15) | 1.56× (14) |
| snb-sf1 | snb-bi | 1.71× (16) | 1.61× (15) | 1.62× (14) |
| **all** | | **1.68×** (32) | **1.63×** (30) | **1.59×** (28) |

Status changes:
- snb-sf0.1 ladybug4j snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-bolt snb-bi/bi1: ok -> error
- snb-sf0.1 ladybug4j-bolt snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-eager snb-bi/bi14: error -> ok
- snb-sf0.1 ladybug4j-eager snb-bi/bi4: error -> ok
- snb-sf1 ladybug4j snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-bolt snb-bi/bi1: ok -> error
- snb-sf1 ladybug4j-bolt snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-eager snb-bi/bi14: error -> ok
- snb-sf1 ladybug4j-eager snb-bi/bi4: error -> ok

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf0.1 | ladybug4j | snb-bi/bi1 | 8.0 | 11.9 | 0.67× |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi10 | 7.8 | 11.1 | 0.70× |
| snb-sf1 | ladybug4j-bolt | snb-bi/bi10 | 25.8 | 32.4 | 0.79× |
| snb-sf0.1 | ladybug4j-bolt | snb-bi/bi7 | 6.1 | 7.6 | 0.80× |
| snb-sf1 | ladybug4j-eager | snb-bi/bi1 | 9.5 | 11.4 | 0.84× |
| snb-sf1 | ladybug4j | snb-bi/bi1 | 10.0 | 11.4 | 0.87× |
| snb-sf1 | ladybug4j | snb-bi/bi2 | 22.4 | 25.2 | 0.89× |
| snb-sf0.1 | ladybug4j | snb-bi/bi7 | 5.7 | 6.4 | 0.89× |

## temporal  (aws-all2-temporal -> aws-all4-temporal)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| temporal-sf1 | custom/temporal | 1.00× (52) | 0.97× (52) | 0.98× (52) |
| temporal-sf10 | custom/temporal | 1.02× (52) | 1.01× (52) | 1.04× (52) |
| **all** | | **1.01×** (104) | **0.99×** (104) | **1.01×** (104) |

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| temporal-sf1 | ladybug4j-eager | custom/temporal/a05 | 5.4 | 17.1 | 0.32× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a11 | 3.8 | 8.8 | 0.44× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a07 | 5.8 | 11.0 | 0.53× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a11 | 4.4 | 8.2 | 0.54× |
| temporal-sf1 | ladybug4j | custom/temporal/b01 | 11.5 | 16.0 | 0.72× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a01 | 9.9 | 13.5 | 0.73× |
| temporal-sf1 | ladybug4j | custom/temporal/a02 | 5.7 | 7.4 | 0.77× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a04 | 8.2 | 10.3 | 0.80× |
| temporal-sf1 | ladybug4j | custom/temporal/a03 | 12.5 | 15.3 | 0.82× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a02_ctl | 7.6 | 9.2 | 0.82× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/a04_ctl | 7.5 | 9.1 | 0.83× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a12 | 1.5 | 1.7 | 0.87× |
| temporal-sf1 | ladybug4j | custom/temporal/a15_ctl | 8.1 | 9.2 | 0.88× |
| temporal-sf1 | ladybug4j-eager | custom/temporal/a15_ctl | 7.7 | 8.7 | 0.88× |
| temporal-sf10 | ladybug4j | custom/temporal/a15 | 12.9 | 14.5 | 0.89× |
| temporal-sf10 | ladybug4j-eager | custom/temporal/a05 | 22.5 | 25.2 | 0.89× |
| temporal-sf1 | ladybug4j-bolt | custom/temporal/b01 | 10.5 | 11.8 | 0.89× |
| temporal-sf10 | ladybug4j | custom/temporal/a12 | 8.5 | 9.4 | 0.90× |
| temporal-sf1 | ladybug4j | custom/temporal/a06 | 14.4 | 16.1 | 0.90× |

## spill  (aws-all2-spill -> aws-all4-spill)

| dataset | group | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | spill | 0.99× (8) | 1.03× (8) | 0.96× (8) |
| **all** | | **0.99×** (8) | **1.03×** (8) | **0.96×** (8) |

Status changes:
- snb-sf1 ladybug4j spill/planner/pl2: ok -> oom
- snb-sf1 ladybug4j spill/sort/so2: oom -> error
- snb-sf1 ladybug4j-eager spill/planner/pl2: ok -> oom
- snb-sf1 ladybug4j-eager spill/sort/so1: oom -> error

Slower (after < 0.9× of before speed):
| dataset | engine | query | before ms | after ms | gain |
|---|---|---|---:|---:|---:|
| snb-sf0.1 | ladybug4j-bolt | spill/join/j2 | 116.7 | 137.5 | 0.85× |
| snb-sf0.1 | ladybug4j-bolt | spill/join/j1 | 153.3 | 178.3 | 0.86× |
| snb-sf0.1 | ladybug4j-bolt | spill/planner/pl1 | 108.0 | 121.9 | 0.89× |
| snb-sf0.1 | ladybug4j-eager | spill/planner/pl2 | 32.3 | 36.2 | 0.89× |

### lsqb: query by query (median ms, before -> after, gain = before/after)

| dataset | query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| lsqb-sf0.1 | lsqb/q1 | 269.0 → 258.0 (1.04×) | 263.0 → 265.7 (0.99×) | 258.3 → 241.4 (1.07×) |
| lsqb-sf0.1 | lsqb/q2 | 20.0 → 23.1 (0.86×) | 23.5 → 21.0 (1.12×) | 21.4 → 24.0 (0.89×) |
| lsqb-sf0.1 | lsqb/q3 | 35.8 → 35.9 (1.00×) | 36.4 → 36.8 (0.99×) | 35.5 → 35.9 (0.99×) |
| lsqb-sf0.1 | lsqb/q4 | 8.2 → 7.5 (1.09×) | 6.6 → 6.9 (0.95×) | 7.8 → 7.6 (1.03×) |
| lsqb-sf0.1 | lsqb/q5 | 29.6 → 31.4 (0.94×) | 31.6 → 28.4 (1.11×) | 31.1 → 34.8 (0.90×) |
| lsqb-sf0.1 | lsqb/q6 | 7.4 → 6.9 (1.08×) | 6.2 → 6.0 (1.04×) | 6.0 → 6.6 (0.91×) |
| lsqb-sf0.1 | lsqb/q7 | 73.6 → 79.5 (0.92×) | 78.4 → 85.3 (0.92×) | 88.6 → 84.7 (1.05×) |
| lsqb-sf0.1 | lsqb/q8 | 74.6 → 75.4 (0.99×) | 80.0 → 77.4 (1.03×) | 80.9 → 79.4 (1.02×) |
| lsqb-sf0.1 | lsqb/q9 | 12.8 → 13.0 (0.98×) | 13.1 → 13.0 (1.01×) | 12.9 → 13.2 (0.98×) |
| lsqb-sf1 | lsqb/q1 | 7892.7 → 8093.9 (0.98×) | 8177.6 → 7971.7 (1.03×) | 7918.8 → 8234.5 (0.96×) |
| lsqb-sf1 | lsqb/q2 | 152.2 → 150.1 (1.01×) | 151.8 → 152.2 (1.00×) | 157.5 → 153.2 (1.03×) |
| lsqb-sf1 | lsqb/q3 | 315.2 → 312.1 (1.01×) | 318.9 → 320.3 (1.00×) | 321.6 → 315.8 (1.02×) |
| lsqb-sf1 | lsqb/q4 | 48.6 → 47.9 (1.01×) | 47.7 → 46.1 (1.04×) | 48.3 → 51.7 (0.93×) |
| lsqb-sf1 | lsqb/q5 | 338.3 → 335.3 (1.01×) | 350.3 → 348.0 (1.01×) | 350.6 → 345.9 (1.01×) |
| lsqb-sf1 | lsqb/q6 | 90.2 → 88.6 (1.02×) | 55.5 → 57.9 (0.96×) | 54.5 → 56.6 (0.96×) |
| lsqb-sf1 | lsqb/q7 | 1027.1 → 992.3 (1.04×) | 1065.2 → 1045.0 (1.02×) | 1072.6 → 1070.4 (1.00×) |
| lsqb-sf1 | lsqb/q8 | 1027.3 → 991.6 (1.04×) | 1073.9 → 1029.9 (1.04×) | 1047.1 → 1019.8 (1.03×) |
| lsqb-sf1 | lsqb/q9 | 27.0 → 26.4 (1.02×) | 27.2 → 26.7 (1.02×) | 27.0 → 26.7 (1.01×) |

### snb+finbench+custom: query by query (median ms, before -> after, gain = before/after)

| dataset | query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| finbench-sf0.1 | custom/math/m5 | 47.8 → 39.1 (1.22×) | 51.6 → 38.8 (1.33×) | 41.8 → 38.9 (1.08×) |
| finbench-sf0.1 | custom/math/m6 | 32.8 → 29.1 (1.13×) | 32.2 → 28.7 (1.12×) | 31.3 → 27.8 (1.13×) |
| finbench-sf0.1 | finbench/tcr1 | 8.6 → 13.1 (0.66×) | 19.8 → 18.4 (1.07×) | 18.1 → 13.6 (1.33×) |
| finbench-sf0.1 | finbench/tcr10 | 2.0 → 2.8 (0.71×) | 3.8 → 3.8 (1.01×) | 3.3 → 3.2 (1.04×) |
| finbench-sf0.1 | finbench/tcr11 | 6.7 → 5.5 (1.22×) | 5.9 → 6.2 (0.96×) | 6.8 → 6.9 (0.98×) |
| finbench-sf0.1 | finbench/tcr12 | 1.2 → 0.9 (1.24×) | 1.0 → 1.0 (1.01×) | 1.1 → 1.1 (0.99×) |
| finbench-sf0.1 | finbench/tcr2 | 2.8 → 1.9 (1.44×) | 2.8 → 2.1 (1.36×) | 2.6 → 2.4 (1.06×) |
| finbench-sf0.1 | finbench/tcr3 | 0.8 → 0.9 (0.94×) | 1.3 → 0.9 (1.39×) | 1.2 → 1.2 (1.01×) |
| finbench-sf0.1 | finbench/tcr4 | 2.1 → 2.1 (1.00×) | 2.1 → 2.4 (0.86×) | 2.6 → 2.6 (0.97×) |
| finbench-sf0.1 | finbench/tcr5 | 4.3 → 2.5 (1.76×) | 4.4 → 3.2 (1.35×) | 2.8 → 2.3 (1.22×) |
| finbench-sf0.1 | finbench/tcr6 | 12.8 → 4.9 (2.63×) | 3.4 → 4.1 (0.82×) | 3.3 → 1.3 (2.57×) |
| finbench-sf0.1 | finbench/tcr7 | 1.4 → 0.9 (1.45×) | 1.0 → 1.5 (0.64×) | 0.9 → 0.9 (0.99×) |
| finbench-sf0.1 | finbench/tcr8 | 6.1 → 2.0 (3.03×) | 4.9 → 3.7 (1.32×) | 4.9 → 2.3 (2.16×) |
| finbench-sf0.1 | finbench/tcr9 | 2.0 → 1.2 (1.61×) | 1.3 → 1.4 (0.91×) | 1.1 → 1.0 (1.09×) |
| finbench-sf0.1 | finbench/tsr1 | 1.6 → 2.0 (0.80×) | 1.6 → 1.6 (1.00×) | 2.3 → 1.5 (1.55×) |
| finbench-sf0.1 | finbench/tsr2 | 1.1 → 1.2 (0.97×) | 1.1 → 1.1 (1.02×) | 0.7 → 0.7 (1.01×) |
| finbench-sf0.1 | finbench/tsr3 | 1.2 → 1.0 (1.26×) | 1.2 → 1.3 (0.97×) | 0.8 → 0.9 (0.92×) |
| finbench-sf0.1 | finbench/tsr4 | 0.6 → 0.7 (0.93×) | 1.0 → 0.7 (1.32×) | 0.6 → 0.7 (0.92×) |
| finbench-sf0.1 | finbench/tsr5 | 0.6 → 0.6 (0.96×) | 0.9 → 0.6 (1.39×) | 0.6 → 0.6 (0.95×) |
| finbench-sf0.1 | finbench/tsr6 | 0.6 → 0.7 (0.97×) | 0.7 → 0.7 (1.07×) | 0.6 → 0.6 (1.01×) |
| finbench-sf1 | custom/math/m5 | 70.2 → 67.9 (1.03×) | 55.2 → 54.3 (1.02×) | 56.5 → 55.3 (1.02×) |
| finbench-sf1 | custom/math/m6 | 46.4 → 47.3 (0.98×) | 43.1 → 40.8 (1.06×) | 40.6 → 40.2 (1.01×) |
| finbench-sf1 | finbench/tcr1 | 5.6 → 5.9 (0.96×) | 6.4 → 7.8 (0.82×) | 8.3 → 8.4 (0.99×) |
| finbench-sf1 | finbench/tcr10 | 2.4 → 1.9 (1.27×) | 2.5 → 2.5 (1.00×) | 2.7 → 2.7 (0.99×) |
| finbench-sf1 | finbench/tcr11 | 2.2 → 2.0 (1.07×) | 2.1 → 2.3 (0.91×) | 2.0 → 3.1 (0.65×) |
| finbench-sf1 | finbench/tcr12 | 1.2 → 1.1 (1.10×) | 1.2 → 1.2 (0.97×) | 1.1 → 1.1 (0.96×) |
| finbench-sf1 | finbench/tcr2 | 2.9 → 2.5 (1.15×) | 3.4 → 2.8 (1.23×) | 3.4 → 2.7 (1.22×) |
| finbench-sf1 | finbench/tcr3 | 0.9 → 0.8 (1.08×) | 1.2 → 0.9 (1.36×) | 0.9 → 0.9 (0.99×) |
| finbench-sf1 | finbench/tcr4 | 4.5 → 4.3 (1.03×) | 4.5 → 4.6 (0.97×) | 4.3 → 4.3 (1.01×) |
| finbench-sf1 | finbench/tcr5 | 5.9 → 4.5 (1.30×) | 6.1 → 4.6 (1.31×) | 7.3 → 5.9 (1.25×) |
| finbench-sf1 | finbench/tcr6 | 2.3 → 2.1 (1.11×) | 2.1 → 2.1 (0.99×) | 2.3 → 2.3 (0.98×) |
| finbench-sf1 | finbench/tcr7 | 0.9 → 0.9 (1.04×) | 0.9 → 1.3 (0.65×) | 1.2 → 1.2 (1.01×) |
| finbench-sf1 | finbench/tcr8 | 8.2 → 2.8 (2.93×) | 8.2 → 2.8 (2.92×) | 8.9 → 4.3 (2.07×) |
| finbench-sf1 | finbench/tcr9 | 1.2 → 1.2 (0.98×) | 1.3 → 1.3 (1.00×) | 1.7 → 1.7 (0.97×) |
| finbench-sf1 | finbench/tsr1 | 1.4 → 1.7 (0.85×) | 1.3 → 1.0 (1.31×) | 1.3 → 1.3 (1.04×) |
| finbench-sf1 | finbench/tsr2 | 1.1 → 1.1 (1.01×) | 1.1 → 1.1 (0.98×) | 1.0 → 1.0 (0.95×) |
| finbench-sf1 | finbench/tsr3 | 1.3 → 1.4 (0.98×) | 1.4 → 1.4 (1.00×) | 1.3 → 1.4 (0.97×) |
| finbench-sf1 | finbench/tsr4 | 0.7 → 0.7 (1.05×) | 0.7 → 0.7 (0.90×) | 0.8 → 0.9 (0.96×) |
| finbench-sf1 | finbench/tsr5 | 0.7 → 0.6 (1.08×) | 0.6 → 0.7 (0.93×) | 0.8 → 0.9 (0.94×) |
| finbench-sf1 | finbench/tsr6 | 1.0 → 0.9 (1.04×) | 0.9 → 0.9 (0.93×) | 1.1 → 1.1 (1.00×) |
| snb-sf0.1 | custom/boolean/b1 | 20.1 → 22.3 (0.90×) | 22.5 → 21.7 (1.04×) | 20.6 → 20.5 (1.00×) |
| snb-sf0.1 | custom/boolean/b2 | 57.0 → 55.8 (1.02×) | 59.5 → 55.8 (1.07×) | 57.0 → 56.1 (1.02×) |
| snb-sf0.1 | custom/boolean/b3 | 10.6 → 11.2 (0.95×) | 11.6 → 10.7 (1.08×) | 10.0 → 10.4 (0.96×) |
| snb-sf0.1 | custom/boolean/b4 | 65.6 → 67.0 (0.98×) | 44.6 → 46.3 (0.96×) | 44.1 → 60.9 (0.72×) |
| snb-sf0.1 | custom/boolean/b5 | 8.3 → 7.1 (1.17×) | 7.0 → 6.5 (1.09×) | 7.8 → 6.1 (1.28×) |
| snb-sf0.1 | custom/boolean/b6 | 2.7 → 2.8 (0.98×) | 2.3 → 2.2 (1.07×) | 2.3 → 2.6 (0.87×) |
| snb-sf0.1 | custom/boolean/b7 | 16.4 → 12.9 (1.28×) | 15.1 → 13.7 (1.10×) | 15.0 → 11.8 (1.27×) |
| snb-sf0.1 | custom/boolean/b8 | 18.2 → 16.2 (1.12×) | 17.3 → 14.6 (1.19×) | 17.2 → 12.6 (1.37×) |
| snb-sf0.1 | custom/boolean/b9 | 21.4 → 20.0 (1.07×) | 21.2 → 16.6 (1.28×) | 20.1 → 12.8 (1.56×) |
| snb-sf0.1 | custom/cycles/c1 | 255.2 → 905.8 (0.28×) | 224.8 → 907.8 (0.25×) | 245.0 → 923.0 (0.27×) |
| snb-sf0.1 | custom/cycles/c2 | 18.8 → 141.1 (0.13×) | 20.3 → 142.1 (0.14×) | 19.6 → 142.3 (0.14×) |
| snb-sf0.1 | custom/cycles/c3 | 16.7 → 190.7 (0.09×) | 16.1 → 178.4 (0.09×) | 15.8 → 180.2 (0.09×) |
| snb-sf0.1 | custom/cycles/c4 | 50.7 → 103.4 (0.49×) | 52.9 → 100.6 (0.53×) | 51.0 → 100.7 (0.51×) |
| snb-sf0.1 | custom/degrees/d1 | 6.3 → 6.3 (1.01×) | 6.9 → 12.0 (0.58×) | 6.5 → 6.6 (0.99×) |
| snb-sf0.1 | custom/degrees/d2 | 8.0 → 7.7 (1.03×) | 10.3 → 8.1 (1.27×) | 8.7 → 8.3 (1.04×) |
| snb-sf0.1 | custom/degrees/d3 | 87.1 → 83.0 (1.05×) | 95.1 → 86.6 (1.10×) | 93.9 → 87.0 (1.08×) |
| snb-sf0.1 | custom/degrees/d4 | 36.5 → 32.1 (1.14×) | 39.5 → 34.0 (1.16×) | 39.2 → 38.5 (1.02×) |
| snb-sf0.1 | custom/degrees/d5 | 12.0 → 10.4 (1.15×) | 11.1 → 10.8 (1.02×) | 11.8 → 11.2 (1.05×) |
| snb-sf0.1 | custom/extend/e1 | 2.8 → 2.0 (1.39×) | 2.9 → 2.5 (1.17×) | 3.1 → 2.9 (1.09×) |
| snb-sf0.1 | custom/extend/e2 | 2.7 → 3.3 (0.83×) | 2.1 → 1.7 (1.22×) | 2.1 → 2.0 (1.02×) |
| snb-sf0.1 | custom/extend/e3 | 2.2 → 2.0 (1.09×) | 2.5 → 2.0 (1.25×) | 2.7 → 2.0 (1.35×) |
| snb-sf0.1 | custom/extend/e4 | 1.7 → 1.5 (1.15×) | 1.7 → 1.5 (1.10×) | 2.4 → 1.6 (1.54×) |
| snb-sf0.1 | custom/extend/e5 | 12.4 → 12.6 (0.99×) | 13.0 → 12.8 (1.02×) | 13.2 → 12.5 (1.06×) |
| snb-sf0.1 | custom/factorization/fz1 | 24.9 → 30.6 (0.81×) | 27.0 → 28.1 (0.96×) | 26.6 → 28.6 (0.93×) |
| snb-sf0.1 | custom/factorization/fz2 | 166.1 → 175.2 (0.95×) | 83.2 → 86.4 (0.96×) | 82.2 → 88.5 (0.93×) |
| snb-sf0.1 | custom/factorization/fz3 | 1.8 → 2.1 (0.89×) | 2.0 → 1.7 (1.20×) | 13.6 → 47.6 (0.29×) |
| snb-sf0.1 | custom/factorization/fz4 | 10.9 → 10.4 (1.05×) | 11.9 → 9.8 (1.22×) | 9.0 → 9.4 (0.96×) |
| snb-sf0.1 | custom/factorization/fz5 | 17.9 → 5.8 (3.08×) | 17.2 → 5.6 (3.05×) | 17.1 → 6.0 (2.87×) |
| snb-sf0.1 | custom/factorization/fz6 | 6.0 → 4.3 (1.39×) | 4.9 → 3.9 (1.27×) | 6.5 → 3.9 (1.67×) |
| snb-sf0.1 | custom/factorization/fz7 | 1.6 → 2.0 (0.80×) | 1.0 → 1.8 (0.59×) | 1.0 → 1.2 (0.86×) |
| snb-sf0.1 | custom/fanout/f1 | 9.7 → 8.0 (1.21×) | 8.6 → 7.9 (1.09×) | 8.5 → 7.9 (1.07×) |
| snb-sf0.1 | custom/fanout/f2 | 3.0 → 3.2 (0.93×) | 2.3 → 2.1 (1.07×) | 2.3 → 2.3 (1.04×) |
| snb-sf0.1 | custom/fanout/f3 | 12.8 → 13.4 (0.96×) | 11.9 → 11.3 (1.05×) | 12.0 → 11.7 (1.03×) |
| snb-sf0.1 | custom/fanout/f4 | 2.5 → 2.4 (1.05×) | 2.4 → 2.4 (1.00×) | 2.7 → 7.0 (0.39×) |
| snb-sf0.1 | custom/fanout/f5 | 3.5 → 3.6 (0.99×) | 3.7 → 3.8 (0.97×) | 3.9 → 3.7 (1.04×) |
| snb-sf0.1 | custom/frontier/fr1 | 1.3 → 0.7 (1.71×) | 1.2 → 0.8 (1.53×) | 1.3 → 0.8 (1.64×) |
| snb-sf0.1 | custom/frontier/fr10 | 1.4 → 1.2 (1.18×) | 1.5 → 1.3 (1.18×) | 1.6 → 1.3 (1.25×) |
| snb-sf0.1 | custom/frontier/fr100 | 3.1 → 3.0 (1.05×) | 3.0 → 3.0 (0.99×) | 3.1 → 3.1 (1.01×) |
| snb-sf0.1 | custom/frontier/fr1000 | 9.4 → 9.6 (0.98×) | 8.8 → 9.5 (0.93×) | 49.9 → 50.2 (1.00×) |
| snb-sf0.1 | custom/histogram/h1 | 3.0 → 3.0 (1.00×) | 3.1 → 2.9 (1.06×) | 3.3 → 2.8 (1.16×) |
| snb-sf0.1 | custom/histogram/h2 | 7.9 → 7.7 (1.02×) | 5.7 → 5.1 (1.12×) | 5.8 → 5.0 (1.14×) |
| snb-sf0.1 | custom/histogram/h3 | 3.4 → 3.3 (1.02×) | 3.2 → 2.9 (1.11×) | 3.4 → 2.8 (1.21×) |
| snb-sf0.1 | custom/histogram/h4 | 2.7 → 2.6 (1.05×) | 2.4 → 2.4 (1.01×) | 2.4 → 2.2 (1.10×) |
| snb-sf0.1 | custom/histogram/h5 | 3.4 → 2.8 (1.24×) | 3.0 → 3.2 (0.95×) | 3.2 → 2.7 (1.16×) |
| snb-sf0.1 | custom/histogram/h6 | 3.3 → 4.2 (0.79×) | 4.9 → 2.9 (1.69×) | 3.6 → 4.2 (0.86×) |
| snb-sf0.1 | custom/math/m1 | 2.8 → 2.5 (1.15×) | 1.8 → 1.3 (1.36×) | 2.6 → 1.5 (1.70×) |
| snb-sf0.1 | custom/math/m10 | 7.9 → 7.1 (1.11×) | 7.3 → 8.7 (0.85×) | 9.3 → 7.1 (1.29×) |
| snb-sf0.1 | custom/math/m2 | 17.3 → 16.8 (1.03×) | 16.7 → 16.8 (0.99×) | 17.3 → 16.6 (1.04×) |
| snb-sf0.1 | custom/math/m3 | 9.8 → 9.9 (0.99×) | 9.2 → 8.9 (1.04×) | 11.1 → 8.4 (1.32×) |
| snb-sf0.1 | custom/math/m4 | 20.9 → 22.3 (0.94×) | 15.9 → 14.6 (1.09×) | 18.8 → 14.5 (1.29×) |
| snb-sf0.1 | custom/math/m7 | 5.0 → 4.2 (1.20×) | 4.1 → 4.0 (1.03×) | 4.2 → 3.5 (1.19×) |
| snb-sf0.1 | custom/math/m8 | 32.7 → 33.3 (0.98×) | 4.0 → 4.1 (0.97×) | 5.3 → 5.3 (0.99×) |
| snb-sf0.1 | custom/math/m9 | 8.0 → 8.3 (0.96×) | 5.9 → 6.4 (0.93×) | 6.2 → 6.2 (1.01×) |
| snb-sf0.1 | custom/sparse/p1 | 3.5 → 3.6 (0.95×) | 3.5 → 3.5 (1.02×) | 3.6 → 3.5 (1.03×) |
| snb-sf0.1 | custom/sparse/p2 | 1.7 → 1.7 (1.00×) | 1.7 → 1.6 (1.02×) | 1.7 → 1.6 (1.04×) |
| snb-sf0.1 | custom/sparse/p3 | 1.1 → 1.4 (0.79×) | 1.1 → 1.0 (1.04×) | 1.0 → 1.0 (1.03×) |
| snb-sf0.1 | custom/sparse/p4 | 0.9 → 1.1 (0.77×) | 0.8 → 0.8 (1.05×) | 0.8 → 0.8 (0.99×) |
| snb-sf0.1 | custom/sparse/p5 | 2.3 → 2.3 (1.00×) | 2.2 → 2.3 (0.97×) | 2.4 → 2.2 (1.09×) |
| snb-sf0.1 | custom/sparse/p6 | 1.1 → 1.0 (1.08×) | 1.0 → 1.0 (1.06×) | 1.0 → 1.2 (0.87×) |
| snb-sf0.1 | custom/sparse/p7 | 0.9 → 0.9 (1.01×) | 0.8 → 0.8 (0.99×) | 0.9 → 0.8 (1.03×) |
| snb-sf0.1 | custom/sparse/p8 | 0.8 → 0.8 (0.99×) | 0.8 → 0.8 (1.06×) | 0.8 → 0.8 (1.02×) |
| snb-sf0.1 | custom/strings/s1 | 6.0 → 6.2 (0.96×) | 6.7 → 6.3 (1.06×) | 6.1 → 7.3 (0.83×) |
| snb-sf0.1 | custom/strings/s2 | 9.1 → 9.8 (0.93×) | 8.0 → 10.5 (0.76×) | 8.8 → 8.5 (1.03×) |
| snb-sf0.1 | custom/strings/s3 | 41.5 → 58.1 (0.71×) | 44.8 → 64.6 (0.69×) | 46.4 → 57.0 (0.82×) |
| snb-sf0.1 | custom/strings/s4 | 9.9 → 10.3 (0.96×) | 11.3 → 9.3 (1.21×) | 15.9 → 10.7 (1.48×) |
| snb-sf0.1 | custom/strings/s5 | 4.9 → 4.9 (0.99×) | 4.8 → 4.9 (0.99×) | 4.8 → 4.9 (0.99×) |
| snb-sf0.1 | custom/strings/s6 | 6.6 → 3.9 (1.70×) | 3.9 → 11.5 (0.33×) | 11.2 → 4.4 (2.56×) |
| snb-sf0.1 | custom/triangles/t1 | 11.9 → 12.1 (0.98×) | 11.8 → 11.9 (0.99×) | 12.1 → 11.9 (1.01×) |
| snb-sf0.1 | custom/triangles/t2 | 12.3 → 11.8 (1.04×) | 13.4 → 13.0 (1.03×) | 12.5 → 12.7 (0.99×) |
| snb-sf0.1 | custom/triangles/t3 | 19.9 → 22.6 (0.88×) | 19.0 → 23.4 (0.81×) | 23.3 → 23.2 (1.01×) |
| snb-sf0.1 | custom/triangles/t4 | 4.7 → 4.7 (1.02×) | 4.6 → 5.1 (0.91×) | 4.6 → 4.7 (0.98×) |
| snb-sf0.1 | custom/triangles/t5 | 23.4 → 22.3 (1.05×) | 22.8 → 24.7 (0.92×) | 25.6 → 22.7 (1.13×) |
| snb-sf0.1 | snb-interactive/ic1 | 16.0 → 10.4 (1.53×) | 16.2 → 11.2 (1.45×) | 11.3 → 10.9 (1.04×) |
| snb-sf0.1 | snb-interactive/ic10 | 60.7 → 49.4 (1.23×) | 57.0 → 50.3 (1.13×) | 63.5 → 49.3 (1.29×) |
| snb-sf0.1 | snb-interactive/ic11 | 3.3 → 3.5 (0.93×) | 3.1 → 3.4 (0.90×) | 3.0 → 3.8 (0.79×) |
| snb-sf0.1 | snb-interactive/ic12 | 256.2 → 65.6 (3.90×) | 257.1 → 68.3 (3.76×) | 1031.2 → error |
| snb-sf0.1 | snb-interactive/ic13 | 0.9 → 0.6 (1.39×) | 0.9 → 0.9 (1.07×) | 0.8 → 0.8 (1.09×) |
| snb-sf0.1 | snb-interactive/ic14 | 135.8 → 32.7 (4.16×) | 134.8 → 33.8 (3.98×) | 131.6 → 32.3 (4.07×) |
| snb-sf0.1 | snb-interactive/ic2 | 11.9 → 11.3 (1.06×) | 11.1 → 11.1 (1.00×) | 11.2 → 10.8 (1.04×) |
| snb-sf0.1 | snb-interactive/ic3 | 399.6 → 70.5 (5.67×) | 400.5 → 73.2 (5.47×) | 434.8 → 71.0 (6.12×) |
| snb-sf0.1 | snb-interactive/ic4 | 34.7 → 33.6 (1.03×) | 36.1 → 35.5 (1.02×) | 35.3 → 35.6 (0.99×) |
| snb-sf0.1 | snb-interactive/ic5 | 1488.5 → 1234.8 (1.21×) | 1533.8 → 1261.6 (1.22×) | 1473.9 → 1241.9 (1.19×) |
| snb-sf0.1 | snb-interactive/ic6 | 364.1 → 299.3 (1.22×) | 356.2 → 293.2 (1.22×) | 351.3 → 291.0 (1.21×) |
| snb-sf0.1 | snb-interactive/ic7 | 1396.2 → 40.0 (34.90×) | 1809.8 → 41.2 (43.94×) | 1830.0 → 41.8 (43.81×) |
| snb-sf0.1 | snb-interactive/ic8 | 3.7 → 3.6 (1.02×) | 3.6 → 3.6 (1.00×) | 3.7 → 3.8 (0.96×) |
| snb-sf0.1 | snb-interactive/ic9 | 56.7 → 51.8 (1.10×) | 55.2 → 53.3 (1.04×) | 54.9 → 50.4 (1.09×) |
| snb-sf0.1 | snb-interactive/is1 | 0.5 → 0.5 (0.97×) | 0.5 → 0.5 (0.97×) | 0.6 → 0.5 (1.14×) |
| snb-sf0.1 | snb-interactive/is2 | 626.6 → 3.2 (193.53×) | 625.4 → 3.3 (187.66×) | 630.6 → 3.0 (209.30×) |
| snb-sf0.1 | snb-interactive/is3 | 1.1 → 1.2 (0.85×) | 1.1 → 1.1 (0.97×) | 1.5 → 1.5 (1.00×) |
| snb-sf0.1 | snb-interactive/is4 | 0.3 → 0.3 (1.16×) | 0.3 → 0.3 (1.03×) | 0.4 → 0.4 (1.05×) |
| snb-sf0.1 | snb-interactive/is5 | 0.4 → 0.4 (1.03×) | 0.5 → 0.4 (1.13×) | 0.6 → 0.5 (1.14×) |
| snb-sf0.1 | snb-interactive/is6 | 1.6 → 1.4 (1.18×) | 1.5 → 1.4 (1.04×) | 1.4 → 1.4 (0.99×) |
| snb-sf0.1 | snb-interactive/is7 | 1.8 → 1.7 (1.01×) | 1.8 → 2.2 (0.80×) | 1.8 → 1.8 (1.01×) |
| snb-sf1 | custom/boolean/b1 | 37.2 → 39.9 (0.93×) | 38.2 → 33.1 (1.15×) | 36.2 → 35.8 (1.01×) |
| snb-sf1 | custom/boolean/b2 | 489.5 → 484.2 (1.01×) | 478.7 → 484.7 (0.99×) | 487.4 → 484.3 (1.01×) |
| snb-sf1 | custom/boolean/b3 | 53.5 → 53.5 (1.00×) | 58.5 → 48.0 (1.22×) | 52.6 → 44.8 (1.18×) |
| snb-sf1 | custom/boolean/b4 | 279.6 → 229.5 (1.22×) | 253.9 → 253.8 (1.00×) | 258.8 → 231.8 (1.12×) |
| snb-sf1 | custom/boolean/b5 | 40.1 → 26.5 (1.52×) | 39.7 → 27.2 (1.46×) | 42.7 → 25.1 (1.70×) |
| snb-sf1 | custom/boolean/b6 | 8.7 → 8.2 (1.06×) | 9.5 → 8.4 (1.13×) | 7.9 → 8.4 (0.94×) |
| snb-sf1 | custom/boolean/b7 | 107.0 → 85.6 (1.25×) | 107.7 → 88.4 (1.22×) | 110.5 → 86.8 (1.27×) |
| snb-sf1 | custom/boolean/b8 | 130.7 → 112.1 (1.17×) | 124.3 → 95.0 (1.31×) | 126.9 → 94.0 (1.35×) |
| snb-sf1 | custom/boolean/b9 | 158.5 → 144.6 (1.10×) | 160.2 → 84.9 (1.89×) | 162.1 → 80.9 (2.00×) |
| snb-sf1 | custom/cycles/c1 | 1449.5 → 700.6 (2.07×) | 1412.3 → 702.7 (2.01×) | 1517.3 → 678.5 (2.24×) |
| snb-sf1 | custom/cycles/c2 | 38.1 → 606.9 (0.06×) | 39.3 → 598.4 (0.07×) | 37.9 → 607.6 (0.06×) |
| snb-sf1 | custom/cycles/c3 | 28.0 → 621.6 (0.04×) | 29.2 → 623.4 (0.05×) | 28.3 → 610.8 (0.05×) |
| snb-sf1 | custom/cycles/c4 | 1083.9 → 4760.6 (0.23×) | 1083.0 → 4771.7 (0.23×) | 1158.2 → 4729.1 (0.24×) |
| snb-sf1 | custom/degrees/d1 | 18.8 → 17.5 (1.08×) | 15.7 → 15.0 (1.05×) | 16.0 → 15.1 (1.06×) |
| snb-sf1 | custom/degrees/d2 | 32.1 → 32.5 (0.99×) | 35.0 → 32.0 (1.09×) | 35.3 → 30.7 (1.15×) |
| snb-sf1 | custom/degrees/d3 | 446.0 → 411.8 (1.08×) | 510.6 → 451.1 (1.13×) | 536.2 → 492.4 (1.09×) |
| snb-sf1 | custom/degrees/d4 | 1381.4 → 1199.4 (1.15×) | 1370.7 → 1170.6 (1.17×) | 1403.3 → 1166.0 (1.20×) |
| snb-sf1 | custom/degrees/d5 | 44.1 → 41.5 (1.06×) | 46.1 → 45.0 (1.02×) | 42.8 → 44.8 (0.96×) |
| snb-sf1 | custom/extend/e1 | 1.5 → 1.2 (1.21×) | 1.4 → 1.6 (0.88×) | 1.8 → 1.3 (1.33×) |
| snb-sf1 | custom/extend/e2 | 2.3 → 2.1 (1.10×) | 2.8 → 2.4 (1.13×) | 2.7 → 2.3 (1.18×) |
| snb-sf1 | custom/extend/e3 | 5.8 → 4.8 (1.21×) | 6.3 → 4.8 (1.30×) | 6.7 → 4.8 (1.39×) |
| snb-sf1 | custom/extend/e4 | 2.2 → 2.1 (1.06×) | 2.2 → 1.9 (1.14×) | 3.4 → 2.0 (1.72×) |
| snb-sf1 | custom/extend/e5 | 49.5 → 49.3 (1.01×) | 50.2 → 49.8 (1.01×) | 52.1 → 48.9 (1.06×) |
| snb-sf1 | custom/factorization/fz1 | 73.7 → 100.2 (0.74×) | 80.6 → 83.2 (0.97×) | 81.4 → 86.0 (0.95×) |
| snb-sf1 | custom/factorization/fz2 | 1439.9 → 1448.0 (0.99×) | 592.1 → 619.3 (0.96×) | 583.6 → 635.5 (0.92×) |
| snb-sf1 | custom/factorization/fz3 | 12.2 → 17.1 (0.71×) | 24.4 → 3.1 (7.88×) | 48.1 → 17.1 (2.82×) |
| snb-sf1 | custom/factorization/fz4 | 53.5 → 56.3 (0.95×) | 62.1 → 60.2 (1.03×) | 61.3 → 59.4 (1.03×) |
| snb-sf1 | custom/factorization/fz5 | 68.1 → 52.3 (1.30×) | 55.5 → 37.6 (1.48×) | 57.2 → 39.3 (1.46×) |
| snb-sf1 | custom/factorization/fz6 | 51.6 → 48.4 (1.06×) | 34.2 → 31.9 (1.07×) | 31.4 → 31.5 (1.00×) |
| snb-sf1 | custom/factorization/fz7 | 5.2 → 2.7 (1.95×) | 4.6 → 2.4 (1.94×) | 8.4 → 2.8 (3.03×) |
| snb-sf1 | custom/fanout/f1 | 59.4 → 64.7 (0.92×) | 65.4 → 64.5 (1.01×) | 59.3 → 65.2 (0.91×) |
| snb-sf1 | custom/fanout/f2 | 35.9 → 39.9 (0.90×) | 20.9 → 19.0 (1.10×) | 18.9 → 20.2 (0.94×) |
| snb-sf1 | custom/fanout/f3 | 95.0 → 102.4 (0.93×) | 78.5 → 78.1 (1.00×) | 79.6 → 80.5 (0.99×) |
| snb-sf1 | custom/fanout/f4 | 13.6 → 13.5 (1.01×) | 13.8 → 13.8 (1.01×) | 14.0 → 13.3 (1.05×) |
| snb-sf1 | custom/fanout/f5 | 14.2 → 14.3 (0.99×) | 14.3 → 14.5 (0.99×) | 14.4 → 14.2 (1.02×) |
| snb-sf1 | custom/frontier/fr1 | 2.3 → 1.1 (2.08×) | 2.6 → 1.1 (2.26×) | 1.4 → 1.1 (1.31×) |
| snb-sf1 | custom/frontier/fr10 | 2.9 → 2.8 (1.06×) | 3.2 → 2.8 (1.14×) | 3.0 → 2.8 (1.06×) |
| snb-sf1 | custom/frontier/fr100 | 9.1 → 9.3 (0.98×) | 8.9 → 9.0 (0.99×) | 8.9 → 9.2 (0.97×) |
| snb-sf1 | custom/frontier/fr1000 | 25.8 → 27.0 (0.96×) | 23.9 → 25.8 (0.93×) | 65.4 → 66.2 (0.99×) |
| snb-sf1 | custom/histogram/h1 | 34.3 → 33.6 (1.02×) | 34.2 → 34.2 (1.00×) | 35.1 → 34.0 (1.03×) |
| snb-sf1 | custom/histogram/h2 | 110.0 → 109.9 (1.00×) | 52.6 → 52.3 (1.00×) | 57.6 → 56.7 (1.01×) |
| snb-sf1 | custom/histogram/h3 | 32.9 → 32.8 (1.00×) | 20.3 → 20.2 (1.00×) | 22.2 → 21.5 (1.03×) |
| snb-sf1 | custom/histogram/h4 | 31.0 → 30.1 (1.03×) | 18.1 → 17.0 (1.06×) | 19.7 → 18.1 (1.08×) |
| snb-sf1 | custom/histogram/h5 | 12.0 → 12.9 (0.93×) | 12.6 → 12.1 (1.04×) | 13.2 → 12.2 (1.08×) |
| snb-sf1 | custom/histogram/h6 | 17.4 → 16.1 (1.08×) | 18.0 → 16.2 (1.11×) | 16.8 → 15.9 (1.06×) |
| snb-sf1 | custom/math/m1 | 12.7 → 13.2 (0.96×) | 7.6 → 7.6 (1.01×) | 8.4 → 9.1 (0.92×) |
| snb-sf1 | custom/math/m10 | 40.8 → 42.4 (0.96×) | 45.1 → 41.2 (1.09×) | 48.3 → 44.7 (1.08×) |
| snb-sf1 | custom/math/m2 | 115.8 → 116.8 (0.99×) | 113.6 → 114.0 (1.00×) | 132.5 → 143.9 (0.92×) |
| snb-sf1 | custom/math/m3 | 67.9 → 67.0 (1.01×) | 59.3 → 56.4 (1.05×) | 56.9 → 54.1 (1.05×) |
| snb-sf1 | custom/math/m4 | 189.4 → 187.5 (1.01×) | 118.1 → 116.9 (1.01×) | 117.0 → 111.9 (1.05×) |
| snb-sf1 | custom/math/m7 | 38.7 → 39.9 (0.97×) | 28.2 → 29.9 (0.94×) | 28.8 → 29.4 (0.98×) |
| snb-sf1 | custom/math/m8 | 363.4 → 367.9 (0.99×) | 34.3 → 35.4 (0.97×) | 34.5 → 36.3 (0.95×) |
| snb-sf1 | custom/math/m9 | 50.8 → 50.9 (1.00×) | 35.4 → 38.1 (0.93×) | 36.1 → 37.2 (0.97×) |
| snb-sf1 | custom/sparse/p1 | 16.7 → 17.0 (0.98×) | 16.7 → 16.9 (0.99×) | 17.2 → 16.7 (1.03×) |
| snb-sf1 | custom/sparse/p2 | 6.6 → 7.0 (0.95×) | 6.2 → 6.1 (1.01×) | 6.4 → 6.2 (1.03×) |
| snb-sf1 | custom/sparse/p3 | 4.7 → 4.8 (0.97×) | 4.4 → 4.5 (1.00×) | 4.5 → 4.5 (0.99×) |
| snb-sf1 | custom/sparse/p4 | 4.2 → 4.2 (0.99×) | 3.9 → 3.8 (1.04×) | 4.0 → 3.7 (1.08×) |
| snb-sf1 | custom/sparse/p5 | 21.2 → 20.7 (1.03×) | 20.0 → 20.0 (1.00×) | 20.4 → 20.4 (1.00×) |
| snb-sf1 | custom/sparse/p6 | 5.4 → 5.5 (0.98×) | 4.9 → 4.5 (1.10×) | 4.7 → 4.7 (1.00×) |
| snb-sf1 | custom/sparse/p7 | 2.3 → 2.3 (0.99×) | 2.0 → 2.0 (0.99×) | 2.2 → 2.1 (1.05×) |
| snb-sf1 | custom/sparse/p8 | 2.0 → 1.8 (1.10×) | 1.8 → 1.6 (1.08×) | 1.8 → 1.8 (1.00×) |
| snb-sf1 | custom/strings/s1 | 29.6 → 26.4 (1.12×) | 30.7 → 29.5 (1.04×) | 30.0 → 28.9 (1.04×) |
| snb-sf1 | custom/strings/s2 | 62.7 → 63.3 (0.99×) | 64.0 → 65.8 (0.97×) | 64.8 → 65.5 (0.99×) |
| snb-sf1 | custom/strings/s3 | 1361.8 → 1418.8 (0.96×) | 1500.8 → 1492.1 (1.01×) | 1509.4 → 1429.8 (1.06×) |
| snb-sf1 | custom/strings/s4 | 10.6 → 10.2 (1.03×) | 11.9 → 10.9 (1.09×) | 17.2 → 16.9 (1.02×) |
| snb-sf1 | custom/strings/s5 | 30.4 → 29.0 (1.05×) | 28.8 → 27.3 (1.06×) | 27.7 → 31.8 (0.87×) |
| snb-sf1 | custom/strings/s6 | 13.3 → 14.2 (0.93×) | 15.1 → 16.9 (0.90×) | 15.0 → 14.4 (1.04×) |
| snb-sf1 | custom/triangles/t1 | 107.6 → 108.6 (0.99×) | 107.4 → 111.9 (0.96×) | 114.0 → 112.5 (1.01×) |
| snb-sf1 | custom/triangles/t2 | 102.5 → 103.2 (0.99×) | 107.0 → 112.1 (0.95×) | 114.7 → 110.0 (1.04×) |
| snb-sf1 | custom/triangles/t3 | 370.0 → 385.3 (0.96×) | 381.5 → 369.0 (1.03×) | 384.1 → 346.6 (1.11×) |
| snb-sf1 | custom/triangles/t4 | 20.0 → 19.1 (1.04×) | 18.8 → 18.9 (0.99×) | 19.9 → 18.2 (1.09×) |
| snb-sf1 | custom/triangles/t5 | 249.6 → 241.9 (1.03×) | 253.9 → 252.3 (1.01×) | 254.5 → 246.5 (1.03×) |
| snb-sf1 | snb-interactive/ic1 | 25.7 → 21.4 (1.20×) | 23.2 → 20.4 (1.14×) | 24.7 → 20.1 (1.23×) |
| snb-sf1 | snb-interactive/ic10 | 150.9 → 144.2 (1.05×) | 152.4 → 152.4 (1.00×) | 153.3 → 150.2 (1.02×) |
| snb-sf1 | snb-interactive/ic11 | 7.3 → 7.3 (1.00×) | 7.6 → 7.4 (1.04×) | 7.4 → 7.5 (0.99×) |
| snb-sf1 | snb-interactive/ic12 | 1315.4 → 276.6 (4.76×) | 1280.2 → 286.7 (4.47×) | 4627.1 → error |
| snb-sf1 | snb-interactive/ic13 | 0.8 → 0.7 (1.14×) | 0.8 → 0.7 (1.05×) | 0.7 → 0.8 (0.92×) |
| snb-sf1 | snb-interactive/ic14 | 3901.0 → 216.9 (17.99×) | 4013.0 → 238.1 (16.85×) | 4009.9 → 226.0 (17.74×) |
| snb-sf1 | snb-interactive/ic2 | 31.9 → 32.9 (0.97×) | 32.1 → 31.8 (1.01×) | 32.2 → 32.1 (1.00×) |
| snb-sf1 | snb-interactive/ic3 | 9289.6 → 524.2 (17.72×) | 9543.5 → 553.9 (17.23×) | 9859.9 → 531.4 (18.56×) |
| snb-sf1 | snb-interactive/ic4 | 32.3 → 31.0 (1.04×) | 31.8 → 31.3 (1.02×) | 30.9 → 30.6 (1.01×) |
| snb-sf1 | snb-interactive/ic5 | 14220.7 → 15241.8 (0.93×) | 14278.7 → 15847.4 (0.90×) | 13041.0 → 14047.0 (0.93×) |
| snb-sf1 | snb-interactive/ic6 | 3960.6 → 3571.0 (1.11×) | 3883.3 → 3543.0 (1.10×) | 3791.4 → 3611.4 (1.05×) |
| snb-sf1 | snb-interactive/ic7 | 30098.4 → 371.2 (81.08×) | 30535.4 → 378.1 (80.77×) | 29463.5 → 372.4 (79.12×) |
| snb-sf1 | snb-interactive/ic8 | 9.8 → 9.8 (1.00×) | 9.9 → 9.7 (1.02×) | 10.0 → 9.9 (1.01×) |
| snb-sf1 | snb-interactive/ic9 | 365.0 → 335.5 (1.09×) | 355.8 → 332.6 (1.07×) | 351.7 → 332.5 (1.06×) |
| snb-sf1 | snb-interactive/is1 | 0.6 → 0.6 (1.14×) | 0.6 → 0.6 (1.11×) | 0.6 → 0.6 (1.14×) |
| snb-sf1 | snb-interactive/is2 | 6360.8 → 14.8 (430.42×) | 6382.5 → 12.4 (515.54×) | 6626.4 → 13.4 (494.72×) |
| snb-sf1 | snb-interactive/is3 | 3.3 → 2.3 (1.43×) | 3.1 → 2.4 (1.31×) | 3.2 → 3.2 (1.01×) |
| snb-sf1 | snb-interactive/is4 | 0.3 → 0.3 (1.06×) | 0.4 → 0.4 (1.07×) | 0.4 → 0.4 (1.03×) |
| snb-sf1 | snb-interactive/is5 | 0.5 → 0.5 (1.00×) | 0.6 → 0.4 (1.39×) | 0.5 → 0.6 (0.92×) |
| snb-sf1 | snb-interactive/is6 | 3.3 → 3.6 (0.93×) | 3.1 → 3.9 (0.80×) | 3.5 → 3.3 (1.06×) |
| snb-sf1 | snb-interactive/is7 | 2.1 → 2.2 (0.93×) | 2.2 → 2.6 (0.87×) | 1.8 → 1.8 (0.99×) |

### snb-bi: query by query (median ms, before -> after, gain = before/after)

| dataset | query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | snb-bi/bi1 | 8.0 → 11.9 (0.67×) | 8.3 → 8.0 (1.03×) | 8.6 → error |
| snb-sf0.1 | snb-bi/bi10 | 8.0 → 8.2 (0.97×) | 8.6 → 7.9 (1.10×) | 7.8 → 11.1 (0.70×) |
| snb-sf0.1 | snb-bi/bi11 | 14.0 → 15.0 (0.94×) | 32.5 → 14.8 (2.20×) | 14.1 → 15.6 (0.90×) |
| snb-sf0.1 | snb-bi/bi12 | 210.6 → 24.4 (8.62×) | 209.2 → 26.3 (7.96×) | 224.5 → 23.5 (9.57×) |
| snb-sf0.1 | snb-bi/bi13 | 36.7 → 27.7 (1.32×) | 32.1 → 35.2 (0.91×) | 36.4 → 33.3 (1.09×) |
| snb-sf0.1 | snb-bi/bi14 | error → 57.2 | error → 58.8 | error → 61.9 |
| snb-sf0.1 | snb-bi/bi15 | error → error | error → error | error → error |
| snb-sf0.1 | snb-bi/bi16 | 9.9 → 9.9 (0.99×) | 11.2 → 9.2 (1.21×) | 9.1 → 8.5 (1.07×) |
| snb-sf0.1 | snb-bi/bi17 | 220.6 → 11.6 (18.95×) | 220.0 → 12.2 (18.03×) | 220.8 → 11.2 (19.79×) |
| snb-sf0.1 | snb-bi/bi18 | 31.4 → 16.6 (1.89×) | 32.5 → 17.0 (1.91×) | 32.1 → 16.5 (1.94×) |
| snb-sf0.1 | snb-bi/bi19 | error → error | error → error | error → error |
| snb-sf0.1 | snb-bi/bi2 | 10.1 → 8.4 (1.20×) | 9.3 → 8.7 (1.07×) | 8.8 → 8.9 (0.99×) |
| snb-sf0.1 | snb-bi/bi20 | error → error | error → error | error → error |
| snb-sf0.1 | snb-bi/bi3 | 36.1 → 18.0 (2.01×) | 36.5 → 18.3 (2.00×) | 36.6 → 18.2 (2.01×) |
| snb-sf0.1 | snb-bi/bi4 | 672.7 → 134.1 (5.02×) | error → 151.7 | error → error |
| snb-sf0.1 | snb-bi/bi5 | 13.8 → 13.0 (1.07×) | 15.1 → 13.3 (1.14×) | 14.5 → 14.0 (1.03×) |
| snb-sf0.1 | snb-bi/bi6 | 11.8 → 11.8 (1.01×) | 12.8 → 12.0 (1.06×) | 12.6 → 12.0 (1.05×) |
| snb-sf0.1 | snb-bi/bi7 | 5.7 → 6.4 (0.89×) | 5.8 → 6.3 (0.93×) | 6.1 → 7.6 (0.80×) |
| snb-sf0.1 | snb-bi/bi8 | 19.0 → 18.8 (1.01×) | 19.7 → 19.0 (1.04×) | 18.5 → 18.4 (1.00×) |
| snb-sf0.1 | snb-bi/bi9 | 62.9 → 60.9 (1.03×) | 63.8 → 61.4 (1.04×) | 64.1 → 59.9 (1.07×) |
| snb-sf1 | snb-bi/bi1 | 10.0 → 11.4 (0.87×) | 9.5 → 11.4 (0.84×) | 9.7 → error |
| snb-sf1 | snb-bi/bi10 | 24.8 → 24.1 (1.03×) | 33.2 → 23.1 (1.43×) | 25.8 → 32.4 (0.79×) |
| snb-sf1 | snb-bi/bi11 | 40.1 → 41.3 (0.97×) | 46.9 → 38.6 (1.22×) | 41.3 → 41.6 (0.99×) |
| snb-sf1 | snb-bi/bi12 | 3046.2 → 255.9 (11.90×) | 3097.1 → 221.8 (13.97×) | 3028.9 → 250.9 (12.07×) |
| snb-sf1 | snb-bi/bi13 | 233.1 → 229.5 (1.02×) | 235.3 → 255.6 (0.92×) | 236.0 → 218.3 (1.08×) |
| snb-sf1 | snb-bi/bi14 | error → 377.2 | error → 381.8 | error → 355.9 |
| snb-sf1 | snb-bi/bi15 | error → error | error → error | error → error |
| snb-sf1 | snb-bi/bi16 | 28.7 → 28.4 (1.01×) | 29.9 → 25.7 (1.16×) | 27.0 → 26.2 (1.03×) |
| snb-sf1 | snb-bi/bi17 | 2014.1 → 62.1 (32.41×) | 1965.8 → 62.7 (31.34×) | 1958.8 → 61.7 (31.75×) |
| snb-sf1 | snb-bi/bi18 | 202.0 → 97.5 (2.07×) | 195.7 → 99.5 (1.97×) | 190.3 → 99.1 (1.92×) |
| snb-sf1 | snb-bi/bi19 | error → error | error → error | error → error |
| snb-sf1 | snb-bi/bi2 | 22.4 → 25.2 (0.89×) | 23.3 → 22.9 (1.01×) | 23.2 → 22.2 (1.04×) |
| snb-sf1 | snb-bi/bi20 | error → error | error → error | error → error |
| snb-sf1 | snb-bi/bi3 | 303.6 → 285.6 (1.06×) | 328.7 → 301.3 (1.09×) | 320.0 → 284.8 (1.12×) |
| snb-sf1 | snb-bi/bi4 | 5173.5 → 645.6 (8.01×) | error → 708.7 | error → error |
| snb-sf1 | snb-bi/bi5 | 85.9 → 86.7 (0.99×) | 91.3 → 90.7 (1.01×) | 87.3 → 87.7 (1.00×) |
| snb-sf1 | snb-bi/bi6 | 133.3 → 130.7 (1.02×) | 140.5 → 144.9 (0.97×) | 140.6 → 136.4 (1.03×) |
| snb-sf1 | snb-bi/bi7 | 39.3 → 39.4 (1.00×) | 39.7 → 40.3 (0.98×) | 39.8 → 40.6 (0.98×) |
| snb-sf1 | snb-bi/bi8 | 78.0 → 78.1 (1.00×) | 76.4 → 83.1 (0.92×) | 86.7 → 83.0 (1.04×) |
| snb-sf1 | snb-bi/bi9 | 402.5 → 399.3 (1.01×) | 411.8 → 417.8 (0.99×) | 431.2 → 403.5 (1.07×) |

### temporal: query by query (median ms, before -> after, gain = before/after)

| dataset | query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| temporal-sf1 | custom/temporal/a01 | 9.1 → 8.7 (1.04×) | 9.9 → 13.5 (0.73×) | 11.7 → 10.7 (1.10×) |
| temporal-sf1 | custom/temporal/a01_ctl | 24.3 → 23.8 (1.02×) | 23.5 → 22.3 (1.05×) | 63.4 → 66.1 (0.96×) |
| temporal-sf1 | custom/temporal/a02 | 5.7 → 7.4 (0.77×) | 9.4 → 6.9 (1.37×) | 9.3 → 8.0 (1.16×) |
| temporal-sf1 | custom/temporal/a02_ctl | 7.6 → 7.8 (0.98×) | 9.4 → 8.1 (1.16×) | 7.6 → 9.2 (0.82×) |
| temporal-sf1 | custom/temporal/a03 | 12.5 → 15.3 (0.82×) | 16.0 → 14.9 (1.07×) | 12.4 → 13.8 (0.90×) |
| temporal-sf1 | custom/temporal/a03_ctl | 14.5 → 14.6 (0.99×) | 12.5 → 13.3 (0.94×) | 13.1 → 12.9 (1.02×) |
| temporal-sf1 | custom/temporal/a04 | 7.1 → 7.5 (0.95×) | 8.2 → 10.3 (0.80×) | 9.6 → 8.0 (1.20×) |
| temporal-sf1 | custom/temporal/a04_ctl | 5.8 → 6.4 (0.91×) | 8.3 → 8.2 (1.01×) | 7.5 → 9.1 (0.83×) |
| temporal-sf1 | custom/temporal/a05 | 6.1 → 6.0 (1.01×) | 5.4 → 17.1 (0.32×) | 6.3 → 5.0 (1.26×) |
| temporal-sf1 | custom/temporal/a05_ctl | 6.1 → 6.1 (0.99×) | 7.6 → 8.3 (0.91×) | 7.6 → 8.0 (0.96×) |
| temporal-sf1 | custom/temporal/a06 | 14.4 → 16.1 (0.90×) | 11.5 → 10.3 (1.12×) | 10.7 → 10.2 (1.05×) |
| temporal-sf1 | custom/temporal/a06_ctl | 27.0 → 24.9 (1.09×) | 19.2 → 19.8 (0.97×) | 22.6 → 19.6 (1.15×) |
| temporal-sf1 | custom/temporal/a07 | 3.6 → 3.7 (0.97×) | 4.2 → 4.3 (0.98×) | 5.8 → 11.0 (0.53×) |
| temporal-sf1 | custom/temporal/a07_ctl | 21.3 → 20.8 (1.02×) | 20.3 → 21.2 (0.96×) | 60.9 → 61.9 (0.98×) |
| temporal-sf1 | custom/temporal/a08 | 10.7 → 11.2 (0.95×) | 10.2 → 10.2 (1.01×) | 19.0 → 19.1 (0.99×) |
| temporal-sf1 | custom/temporal/a08_ctl | 26.2 → 22.2 (1.18×) | 21.3 → 17.5 (1.21×) | 43.6 → 40.4 (1.08×) |
| temporal-sf1 | custom/temporal/a09 | 15.8 → 15.7 (1.01×) | 15.2 → 14.8 (1.02×) | 45.3 → 45.9 (0.99×) |
| temporal-sf1 | custom/temporal/a09_ctl | 13.4 → 13.5 (1.00×) | 13.8 → 13.3 (1.04×) | 43.5 → 44.3 (0.98×) |
| temporal-sf1 | custom/temporal/a10 | 17.6 → 15.6 (1.13×) | 9.2 → 9.2 (1.01×) | 23.4 → 23.1 (1.01×) |
| temporal-sf1 | custom/temporal/a10_ctl | 14.8 → 13.4 (1.10×) | 14.6 → 14.1 (1.04×) | 45.4 → 45.2 (1.00×) |
| temporal-sf1 | custom/temporal/a11 | 1.9 → 1.7 (1.08×) | 4.4 → 8.2 (0.54×) | 3.8 → 8.8 (0.44×) |
| temporal-sf1 | custom/temporal/a11_ctl | 3.9 → 3.8 (1.01×) | 3.6 → 3.2 (1.12×) | 3.7 → 3.5 (1.05×) |
| temporal-sf1 | custom/temporal/a12 | 1.9 → 1.8 (1.03×) | 1.5 → 1.7 (0.87×) | 2.0 → 2.1 (0.95×) |
| temporal-sf1 | custom/temporal/a12_ctl | 3.7 → 3.7 (1.00×) | 3.0 → 3.2 (0.95×) | 3.9 → 3.8 (1.04×) |
| temporal-sf1 | custom/temporal/a13 | 1.9 → 1.7 (1.10×) | 1.5 → 1.6 (0.96×) | 1.9 → 2.0 (0.93×) |
| temporal-sf1 | custom/temporal/a13_ctl | 3.5 → 3.9 (0.91×) | 3.6 → 3.5 (1.04×) | 3.6 → 3.6 (1.00×) |
| temporal-sf1 | custom/temporal/a14 | 4.2 → 3.6 (1.15×) | 4.6 → 4.7 (0.98×) | 5.3 → 5.0 (1.06×) |
| temporal-sf1 | custom/temporal/a14_ctl | 46.3 → 44.3 (1.05×) | 24.7 → 23.8 (1.04×) | 23.7 → 24.3 (0.97×) |
| temporal-sf1 | custom/temporal/a15 | 2.7 → 2.6 (1.06×) | 2.4 → 2.6 (0.92×) | 2.8 → 2.8 (1.00×) |
| temporal-sf1 | custom/temporal/a15_ctl | 8.1 → 9.2 (0.88×) | 7.7 → 8.7 (0.88×) | 8.7 → 8.7 (1.00×) |
| temporal-sf1 | custom/temporal/b01 | 11.5 → 16.0 (0.72×) | 12.1 → 11.6 (1.04×) | 10.5 → 11.8 (0.89×) |
| temporal-sf1 | custom/temporal/b01_ctl | 40.1 → 37.9 (1.06×) | 38.9 → 28.0 (1.39×) | 29.5 → 28.4 (1.04×) |
| temporal-sf1 | custom/temporal/b02 | 271.9 → 256.4 (1.06×) | 265.1 → 293.2 (0.90×) | 288.2 → 287.3 (1.00×) |
| temporal-sf1 | custom/temporal/b02_ctl | 431.0 → 441.4 (0.98×) | 444.8 → 439.9 (1.01×) | 442.8 → 422.2 (1.05×) |
| temporal-sf1 | custom/temporal/c01 | 151.2 → 152.6 (0.99×) | 151.7 → 152.4 (1.00×) | 149.3 → 149.0 (1.00×) |
| temporal-sf1 | custom/temporal/c01_ctl | 515.0 → 505.4 (1.02×) | 520.3 → 514.8 (1.01×) | 516.8 → 520.6 (0.99×) |
| temporal-sf1 | custom/temporal/c02 | 147.6 → 148.1 (1.00×) | 147.5 → 148.1 (1.00×) | 145.4 → 146.8 (0.99×) |
| temporal-sf1 | custom/temporal/c02_ctl | 511.2 → 501.5 (1.02×) | 517.3 → 518.5 (1.00×) | 509.4 → 518.1 (0.98×) |
| temporal-sf1 | custom/temporal/c03 | 5.2 → 4.7 (1.09×) | 5.1 → 5.1 (1.00×) | 5.8 → 5.3 (1.11×) |
| temporal-sf1 | custom/temporal/c03_ctl | 10.9 → 11.0 (0.98×) | 11.7 → 12.1 (0.97×) | 15.2 → 15.5 (0.98×) |
| temporal-sf1 | custom/temporal/c04 | 150.5 → 150.4 (1.00×) | 148.5 → 150.2 (0.99×) | 146.5 → 148.8 (0.98×) |
| temporal-sf1 | custom/temporal/c04_ctl | 1006.3 → 994.2 (1.01×) | 1026.2 → 1015.0 (1.01×) | 992.7 → 1010.4 (0.98×) |
| temporal-sf1 | custom/temporal/c05 | 150.7 → 151.9 (0.99×) | 150.1 → 151.5 (0.99×) | 148.2 → 150.0 (0.99×) |
| temporal-sf1 | custom/temporal/c05_ctl | 1011.5 → 985.1 (1.03×) | 1022.7 → 1012.4 (1.01×) | 1012.3 → 1024.4 (0.99×) |
| temporal-sf1 | custom/temporal/c06 | 4.4 → 4.6 (0.95×) | 4.8 → 4.6 (1.05×) | 5.1 → 4.3 (1.18×) |
| temporal-sf1 | custom/temporal/c06_ctl | 19.6 → 19.3 (1.02×) | 20.3 → 20.2 (1.01×) | 31.5 → 32.0 (0.98×) |
| temporal-sf1 | custom/temporal/c07 | 150.0 → 149.8 (1.00×) | 149.0 → 149.9 (0.99×) | 146.6 → 148.8 (0.99×) |
| temporal-sf1 | custom/temporal/c07_ctl | 1955.7 → 1973.7 (0.99×) | 1975.1 → 1972.3 (1.00×) | 2048.6 → 2091.7 (0.98×) |
| temporal-sf1 | custom/temporal/c08 | 151.4 → 152.1 (1.00×) | 149.5 → 149.9 (1.00×) | 148.1 → 150.8 (0.98×) |
| temporal-sf1 | custom/temporal/c08_ctl | 1934.2 → 1905.0 (1.02×) | 1977.8 → 1964.3 (1.01×) | 2046.3 → 2085.5 (0.98×) |
| temporal-sf1 | custom/temporal/c09 | 4.9 → 4.4 (1.11×) | 4.3 → 4.5 (0.96×) | 5.3 → 5.0 (1.05×) |
| temporal-sf1 | custom/temporal/c09_ctl | 37.3 → 35.5 (1.05×) | 36.8 → 37.4 (0.98×) | 61.4 → 63.2 (0.97×) |
| temporal-sf10 | custom/temporal/a01 | 22.2 → 22.9 (0.97×) | 20.3 → 20.2 (1.00×) | 33.7 → 33.0 (1.02×) |
| temporal-sf10 | custom/temporal/a01_ctl | 180.2 → 183.8 (0.98×) | 177.1 → 181.3 (0.98×) | 504.3 → 490.3 (1.03×) |
| temporal-sf10 | custom/temporal/a02 | 23.9 → 20.9 (1.14×) | 20.4 → 20.5 (1.00×) | 21.2 → 19.1 (1.11×) |
| temporal-sf10 | custom/temporal/a02_ctl | 42.6 → 40.8 (1.04×) | 43.0 → 43.9 (0.98×) | 44.9 → 43.3 (1.04×) |
| temporal-sf10 | custom/temporal/a03 | 77.6 → 79.5 (0.98×) | 73.8 → 73.0 (1.01×) | 74.5 → 73.8 (1.01×) |
| temporal-sf10 | custom/temporal/a03_ctl | 99.2 → 97.6 (1.02×) | 94.9 → 92.7 (1.02×) | 96.0 → 93.5 (1.03×) |
| temporal-sf10 | custom/temporal/a04 | 39.8 → 39.1 (1.02×) | 37.5 → 36.0 (1.04×) | 47.0 → 46.1 (1.02×) |
| temporal-sf10 | custom/temporal/a04_ctl | 32.4 → 33.3 (0.97×) | 35.1 → 36.5 (0.96×) | 46.3 → 43.3 (1.07×) |
| temporal-sf10 | custom/temporal/a05 | 29.3 → 28.5 (1.03×) | 22.5 → 25.2 (0.89×) | 22.6 → 24.4 (0.93×) |
| temporal-sf10 | custom/temporal/a05_ctl | 41.8 → 40.3 (1.04×) | 42.8 → 44.2 (0.97×) | 43.8 → 42.4 (1.03×) |
| temporal-sf10 | custom/temporal/a06 | 85.6 → 93.4 (0.92×) | 59.5 → 58.3 (1.02×) | 62.1 → 63.1 (0.98×) |
| temporal-sf10 | custom/temporal/a06_ctl | 215.1 → 204.5 (1.05×) | 122.9 → 127.2 (0.97×) | 138.6 → 132.4 (1.05×) |
| temporal-sf10 | custom/temporal/a07 | 16.3 → 16.1 (1.01×) | 15.6 → 16.8 (0.93×) | 28.8 → 27.5 (1.05×) |
| temporal-sf10 | custom/temporal/a07_ctl | 188.0 → 186.0 (1.01×) | 172.7 → 178.4 (0.97×) | 513.0 → 489.9 (1.05×) |
| temporal-sf10 | custom/temporal/a08 | 75.8 → 69.0 (1.10×) | 66.7 → 57.8 (1.15×) | 124.2 → 111.3 (1.12×) |
| temporal-sf10 | custom/temporal/a08_ctl | 230.4 → 195.6 (1.18×) | 175.9 → 152.4 (1.15×) | 357.1 → 304.5 (1.17×) |
| temporal-sf10 | custom/temporal/a09 | 142.5 → 140.9 (1.01×) | 134.8 → 135.7 (0.99×) | 436.1 → 389.6 (1.12×) |
| temporal-sf10 | custom/temporal/a09_ctl | 122.9 → 123.3 (1.00×) | 124.0 → 124.5 (1.00×) | 408.9 → 385.3 (1.06×) |
| temporal-sf10 | custom/temporal/a10 | 142.9 → 140.4 (1.02×) | 66.2 → 65.4 (1.01×) | 177.4 → 165.2 (1.07×) |
| temporal-sf10 | custom/temporal/a10_ctl | 134.7 → 132.7 (1.02×) | 128.5 → 130.4 (0.99×) | 433.2 → 390.3 (1.11×) |
| temporal-sf10 | custom/temporal/a11 | 10.2 → 9.7 (1.05×) | 9.1 → 7.4 (1.23×) | 9.0 → 7.3 (1.22×) |
| temporal-sf10 | custom/temporal/a11_ctl | 26.2 → 26.2 (1.00×) | 22.0 → 20.5 (1.08×) | 21.6 → 20.9 (1.04×) |
| temporal-sf10 | custom/temporal/a12 | 8.5 → 9.4 (0.90×) | 7.4 → 7.1 (1.05×) | 7.1 → 6.7 (1.06×) |
| temporal-sf10 | custom/temporal/a12_ctl | 25.9 → 26.5 (0.98×) | 20.9 → 20.2 (1.04×) | 20.5 → 20.8 (0.99×) |
| temporal-sf10 | custom/temporal/a13 | 8.7 → 8.4 (1.03×) | 6.9 → 6.3 (1.09×) | 7.9 → 6.9 (1.14×) |
| temporal-sf10 | custom/temporal/a13_ctl | 26.1 → 26.2 (0.99×) | 20.9 → 20.6 (1.02×) | 21.3 → 21.2 (1.01×) |
| temporal-sf10 | custom/temporal/a14 | 11.4 → 12.2 (0.93×) | 9.3 → 8.5 (1.09×) | 9.6 → 10.0 (0.97×) |
| temporal-sf10 | custom/temporal/a14_ctl | 384.3 → 370.7 (1.04×) | 194.7 → 191.5 (1.02×) | 194.9 → 188.6 (1.03×) |
| temporal-sf10 | custom/temporal/a15 | 12.9 → 14.5 (0.89×) | 11.5 → 11.5 (1.00×) | 11.2 → 10.5 (1.07×) |
| temporal-sf10 | custom/temporal/a15_ctl | 64.9 → 65.3 (0.99×) | 64.2 → 61.5 (1.04×) | 62.7 → 61.1 (1.03×) |
| temporal-sf10 | custom/temporal/b01 | 100.4 → 94.2 (1.06×) | 88.9 → 87.9 (1.01×) | 87.5 → 85.7 (1.02×) |
| temporal-sf10 | custom/temporal/b01_ctl | 326.3 → 317.2 (1.03×) | 148.4 → 147.8 (1.00×) | 151.2 → 149.7 (1.01×) |
| temporal-sf10 | custom/temporal/b02 | 2810.6 → 2820.6 (1.00×) | 2816.0 → 2746.2 (1.03×) | 3049.3 → 2883.9 (1.06×) |
| temporal-sf10 | custom/temporal/b02_ctl | 4267.8 → 4362.3 (0.98×) | 4513.6 → 4364.4 (1.03×) | 4594.2 → 4431.0 (1.04×) |
| temporal-sf10 | custom/temporal/c01 | 2333.3 → 2339.9 (1.00×) | 2340.6 → 2376.2 (0.98×) | 2381.3 → 2327.2 (1.02×) |
| temporal-sf10 | custom/temporal/c01_ctl | 6044.6 → 6066.6 (1.00×) | 6016.6 → 6016.1 (1.00×) | 6127.0 → 6002.0 (1.02×) |
| temporal-sf10 | custom/temporal/c02 | 2350.4 → 2349.0 (1.00×) | 2319.0 → 2322.4 (1.00×) | 2356.0 → 2274.3 (1.04×) |
| temporal-sf10 | custom/temporal/c02_ctl | 5998.7 → 6014.0 (1.00×) | 5986.2 → 5908.6 (1.01×) | 6104.5 → 5948.9 (1.03×) |
| temporal-sf10 | custom/temporal/c03 | 17.5 → 19.5 (0.90×) | 18.5 → 18.9 (0.98×) | 19.0 → 18.9 (1.01×) |
| temporal-sf10 | custom/temporal/c03_ctl | 23.2 → 22.0 (1.05×) | 24.0 → 24.4 (0.98×) | 28.8 → 27.9 (1.03×) |
| temporal-sf10 | custom/temporal/c04 | 2358.8 → 2341.9 (1.01×) | 2335.2 → 2343.9 (1.00×) | 2378.3 → 2333.6 (1.02×) |
| temporal-sf10 | custom/temporal/c04_ctl | 12825.0 → 12735.3 (1.01×) | 12782.1 → 12564.1 (1.02×) | 13010.3 → 12707.0 (1.02×) |
| temporal-sf10 | custom/temporal/c05 | 2407.8 → 2415.3 (1.00×) | 2391.3 → 2410.3 (0.99×) | 2434.4 → 2380.2 (1.02×) |
| temporal-sf10 | custom/temporal/c05_ctl | 12997.1 → 12638.1 (1.03×) | 12777.1 → 12584.5 (1.02×) | 13001.4 → 12744.7 (1.02×) |
| temporal-sf10 | custom/temporal/c06 | 20.5 → 17.4 (1.18×) | 17.1 → 17.4 (0.98×) | 17.7 → 17.6 (1.01×) |
| temporal-sf10 | custom/temporal/c06_ctl | 31.5 → 31.5 (1.00×) | 32.9 → 31.3 (1.05×) | 45.9 → 43.7 (1.05×) |
| temporal-sf10 | custom/temporal/c07 | 2475.0 → 2362.1 (1.05×) | 2347.2 → 2385.8 (0.98×) | 2358.8 → 2309.1 (1.02×) |
| temporal-sf10 | custom/temporal/c07_ctl | 24358.5 → 23865.6 (1.02×) | 24153.1 → 23554.1 (1.03×) | 24652.7 → 24006.9 (1.03×) |
| temporal-sf10 | custom/temporal/c08 | 2437.9 → 2380.2 (1.02×) | 2403.7 → 2429.5 (0.99×) | 2403.7 → 2365.5 (1.02×) |
| temporal-sf10 | custom/temporal/c08_ctl | 24348.3 → 23781.1 (1.02×) | 24000.6 → 23495.6 (1.02×) | 24637.3 → 23827.9 (1.03×) |
| temporal-sf10 | custom/temporal/c09 | 22.8 → 17.1 (1.34×) | 17.0 → 17.0 (1.00×) | 17.8 → 16.8 (1.06×) |
| temporal-sf10 | custom/temporal/c09_ctl | 51.7 → 50.3 (1.03×) | 51.4 → 50.7 (1.01×) | 85.8 → 80.4 (1.07×) |

### spill: query by query (median ms, before -> after, gain = before/after)

| dataset | query | ladybug4j | ladybug4j-eager | ladybug4j-bolt |
|---|---|---:|---:|---:|
| snb-sf0.1 | spill/agg/a1 | 400.7 → 402.5 (1.00×) | 498.8 → 487.8 (1.02×) | 512.2 → 493.1 (1.04×) |
| snb-sf0.1 | spill/agg/a2 | 497.7 → 523.1 (0.95×) | 518.4 → 509.1 (1.02×) | 507.6 → 510.1 (1.00×) |
| snb-sf0.1 | spill/join/j1 | 145.2 → 150.1 (0.97×) | 156.0 → 135.4 (1.15×) | 153.3 → 178.3 (0.86×) |
| snb-sf0.1 | spill/join/j2 | 142.6 → 135.7 (1.05×) | 128.6 → 130.8 (0.98×) | 116.7 → 137.5 (0.85×) |
| snb-sf0.1 | spill/planner/pl1 | 104.5 → 98.9 (1.06×) | 107.2 → 98.3 (1.09×) | 108.0 → 121.9 (0.89×) |
| snb-sf0.1 | spill/planner/pl2 | 28.1 → 30.5 (0.92×) | 32.3 → 36.2 (0.89×) | 36.4 → 39.3 (0.93×) |
| snb-sf0.1 | spill/sort/so1 | 342.3 → 343.3 (1.00×) | 334.3 → 326.2 (1.02×) | 339.0 → 329.5 (1.03×) |
| snb-sf0.1 | spill/sort/so2 | 289.6 → 294.2 (0.98×) | 321.2 → 295.5 (1.09×) | 312.6 → 285.2 (1.10×) |
| snb-sf1 | spill/agg/a1 | timeout → timeout | timeout → timeout | timeout → timeout |
| snb-sf1 | spill/agg/a2 | timeout → timeout | timeout → timeout | timeout → timeout |
| snb-sf1 | spill/join/j1 | error → error | error → error | error → error |
| snb-sf1 | spill/join/j2 | error → error | error → error | oom → oom |
| snb-sf1 | spill/planner/pl1 | oom → oom | oom → oom | oom → oom |
| snb-sf1 | spill/planner/pl2 | 7736.5 → oom | 8247.7 → oom | oom → oom |
| snb-sf1 | spill/sort/so1 | error → error | oom → error | error → error |
| snb-sf1 | spill/sort/so2 | oom → error | error → error | error → error |
