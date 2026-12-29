# Run `aws-ng-main`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neug': '0.4.1'}
- Git: {'sha': '052c93f176420b2613ce62916f1d5edb156a075e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — custom/boolean

| query | neug |
|---|---:|
| b1 | 16.4 ? |
| b2 | error |
| b3 | 54.9 ? |
| b4 | 85.0 ? |
| b5 | 125.8 ? |
| b6 | 1.2 ? |
| b7 | 222.2 ? |
| b8 | 292.7 ? |
| b9 | 453.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/cycles

| query | neug |
|---|---:|
| c1 | 214.8 ? |
| c2 | 33.3 ? |
| c3 | 28.6 ? |
| c4 | 211.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/datetime

| query | neug |
|---|---:|
| ts1 | error |
| ts2 | error |
| ts3 | error |
| ts4 | error |
| ts5 | 67.7 ? |
| ts6 | error |
| ts7 | 59.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/degrees

| query | neug |
|---|---:|
| d1 | 1.0 ? |
| d2 | 6.0 ? |
| d3 | error |
| d4 | 165.5 ? |
| d5 | 23.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/extend

| query | neug |
|---|---:|
| e1 | 0.0 ? |
| e2 | 0.4 ? |
| e3 | 0.3 ? |
| e4 | 0.0 ? |
| e5 | 1.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/factorization

| query | neug |
|---|---:|
| fz1 | 370.5 ? |
| fz2 | 371.7 ? |
| fz3 | 126.7 ? |
| fz4 | 87.7 ? |
| fz5 | 126.4 ? |
| fz6 | 127.3 ? |
| fz7 | 1.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/fanout

| query | neug |
|---|---:|
| f1 | 7.6 ? |
| f2 | 126.8 ? |
| f3 | 29.3 ? |
| f4 | 1.7 ? |
| f5 | 4.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/frontier

| query | neug |
|---|---:|
| fr1 | 0.1 ? |
| fr10 | 1.0 ? |
| fr100 | 9.7 ? |
| fr1000 | 92.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/histogram

| query | neug |
|---|---:|
| h1 | 74.2 ? |
| h2 | 318.5 ? |
| h3 | 207.1 ? |
| h4 | 196.4 ? |
| h5 | 113.4 ? |
| h6 | 31.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/math

| query | neug |
|---|---:|
| m1 | 162.9 ? |
| m2 | error |
| m3 | error |
| m4 | error |
| m7 | 74.9 ? |
| m8 | 196.7 ? |
| m9 | 1.08s ? |
| m10 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/open

| query | neug |
|---|---:|
| op1 | 131.7 ? |
| op2 | 135.4 ? |
| op3 | 139.3 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/scan

| query | neug |
|---|---:|
| sc1 | 2.9 ? |
| sc2 | 10.5 ? |
| sc3 | 27.1 ? |
| sc4 | 12.1 ? |
| sc5 | 4.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/sparse

| query | neug |
|---|---:|
| p1 | 2.2 ? |
| p2 | 0.6 ? |
| p3 | 0.5 ? |
| p4 | 0.4 ? |
| p5 | 13.4 ? |
| p6 | 11.5 ? |
| p7 | 11.3 ? |
| p8 | 11.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/strings

| query | neug |
|---|---:|
| s1 | error |
| s2 | error |
| s3 | error |
| s4 | 11.6 ? |
| s5 | error |
| s6 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — custom/triangles

| query | neug |
|---|---:|
| t1 | 35.5 ? |
| t2 | 32.3 ? |
| t3 | 43.9 ? |
| t4 | 53.5 ? |
| t5 | 39.4 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf0.1 — snb-interactive

| query | neug |
|---|---:|
| ic1 | error |
| ic2 | 0.4 ? |
| ic3 | error |
| ic4 | 8.0 ? |
| ic5 | error |
| ic6 | error |
| ic7 | error |
| ic8 | 0.1 ? |
| ic9 | 3.3 ? |
| is1 | 0.0 ? |
| is2 | 0.1 ? |
| is3 | 0.3 ? |
| is4 | 0.0 ? |
| is5 | 0.0 ? |
| is6 | 0.0 ? |
| is7 | 0.1 ? |
| ic10 | error |
| ic11 | 1.1 ? |
| ic12 | error |
| ic13 | 0.0 ? |
| ic14 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/boolean

| query | neug |
|---|---:|
| b1 | 195.6 ? |
| b2 | error |
| b3 | 688.1 ? |
| b4 | 574.3 ? |
| b5 | 1.37s ? |
| b6 | 12.9 ? |
| b7 | 2.41s ? |
| b8 | 3.18s ? |
| b9 | 4.89s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/cycles

| query | neug |
|---|---:|
| c1 | 1.49s ? |
| c2 | 134.2 ? |
| c3 | 118.5 ? |
| c4 | 1.20s ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/datetime

| query | neug |
|---|---:|
| ts1 | error |
| ts2 | error |
| ts3 | error |
| ts4 | error |
| ts5 | 732.2 ? |
| ts6 | error |
| ts7 | 633.6 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/degrees

| query | neug |
|---|---:|
| d1 | 10.7 ? |
| d2 | 74.1 ? |
| d3 | error |
| d4 | 4.86s ? |
| d5 | 269.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/extend

| query | neug |
|---|---:|
| e1 | 0.0 ? |
| e2 | 1.1 ? |
| e3 | 0.9 ? |
| e4 | 0.0 ? |
| e5 | 9.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/factorization

| query | neug |
|---|---:|
| fz1 | 3.17s ? |
| fz2 | 5.01s ? |
| fz3 | 5.01s ? |
| fz4 | 1.63s ? |
| fz5 | 3.75s ? |
| fz6 | 3.77s ? |
| fz7 | 23.7 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/fanout

| query | neug |
|---|---:|
| f1 | 71.4 ? |
| f2 | 3.79s ? |
| f3 | 375.9 ? |
| f4 | 49.2 ? |
| f5 | 23.1 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/frontier

| query | neug |
|---|---:|
| fr1 | 0.4 ? |
| fr10 | 4.1 ? |
| fr100 | 40.8 ? |
| fr1000 | 409.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/histogram

| query | neug |
|---|---:|
| h1 | 2.29s ? |
| h2 | 10.69s ? |
| h3 | 7.65s ? |
| h4 | 6.36s ? |
| h5 | 3.09s ? |
| h6 | 377.5 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/math

| query | neug |
|---|---:|
| m1 | 1.50s ? |
| m2 | error |
| m3 | error |
| m4 | error |
| m7 | 795.5 ? |
| m8 | 2.10s ? |
| m9 | 11.07s ? |
| m10 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/open

| query | neug |
|---|---:|
| op1 | 281.2 ? |
| op2 | 286.7 ? |
| op3 | 290.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/scan

| query | neug |
|---|---:|
| sc1 | 35.1 ? |
| sc2 | 94.0 ? |
| sc3 | 582.9 ? |
| sc4 | 130.3 ? |
| sc5 | 88.2 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/sparse

| query | neug |
|---|---:|
| p1 | 42.2 ? |
| p2 | 7.8 ? |
| p3 | 4.3 ? |
| p4 | 3.8 ? |
| p5 | 193.3 ? |
| p6 | 159.9 ? |
| p7 | 156.0 ? |
| p8 | 155.9 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/strings

| query | neug |
|---|---:|
| s1 | error |
| s2 | error |
| s3 | error |
| s4 | 29.6 ? |
| s5 | error |
| s6 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — custom/triangles

| query | neug |
|---|---:|
| t1 | 855.7 ? |
| t2 | 785.4 ? |
| t3 | 1.07s ? |
| t4 | 187.9 ? |
| t5 | 454.0 ? |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-interactive

| query | neug |
|---|---:|
| ic1 | error |
| ic2 | 3.6 ? |
| ic3 | error |
| ic4 | 43.8 ? |
| ic5 | error |
| ic6 | error |
| ic7 | error |
| ic8 | 0.2 ? |
| ic9 | 38.6 ? |
| is1 | 0.0 ? |
| is2 | 0.1 ? |
| is3 | 0.7 ? |
| is4 | 0.0 ? |
| is5 | 0.0 ? |
| is6 | 0.0 ? |
| is7 | 0.1 ? |
| ic10 | error |
| ic11 | 5.5 ? |
| ic12 | error |
| ic13 | 0.0 ? |
| ic14 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — custom/math

| query | neug |
|---|---:|
| m5 | 23.7 ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf0.1 — finbench

| query | neug |
|---|---:|
| tcr1 | error |
| tcr2 | error |
| tcr3 | 0.0 ? |
| tcr4 | error |
| tcr5 | error |
| tcr6 | error |
| tcr7 | error |
| tcr8 | error |
| tcr9 | error |
| tsr1 | 0.0 ? |
| tsr2 | error |
| tsr3 | error |
| tsr4 | error |
| tsr5 | error |
| tsr6 | 0.1 ? |
| tcr10 | error |
| tcr11 | error |
| tcr12 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — custom/math

| query | neug |
|---|---:|
| m5 | 255.9 ? |
| m6 | n/i |
| **speedup vs neo4j-community** (geomean, n) | – |

## finbench-sf1 — finbench

| query | neug |
|---|---:|
| tcr1 | error |
| tcr2 | error |
| tcr3 | 0.0 ? |
| tcr4 | error |
| tcr5 | error |
| tcr6 | error |
| tcr7 | error |
| tcr8 | error |
| tcr9 | error |
| tsr1 | 0.0 ? |
| tsr2 | error |
| tsr3 | error |
| tsr4 | error |
| tsr5 | error |
| tsr6 | 0.1 ? |
| tcr10 | error |
| tcr11 | error |
| tcr12 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neug | custom/boolean/b2 | error | RuntimeError: Failed to execute query: MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person) WHERE (p.gender = c.gender) XOR (p.browserUsed = m.browserUsed) XOR (m.length > 100) RETUR |
| snb-sf0.1 | neug | custom/datetime/ts1 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts RETURN date_part('year', ts) AS year, date_part('month', ts) AS month, count(*) AS comment |
| snb-sf0.1 | neug | custom/datetime/ts2 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts, p.birthday AS b WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, da |
| snb-sf0.1 | neug | custom/datetime/ts3 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH date_trunc('month', c.creationDate) AS month,      date_trunc('week', c.creationDate) AS week,      date_trunc( |
| snb-sf0.1 | neug | custom/datetime/ts4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH CAST(c.creationDate AS DATE) AS d, p.birthday AS b RETURN count(*) AS comments,        sum(d - b) AS sumAgeDays |
| snb-sf0.1 | neug | custom/datetime/ts6 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH epoch_ms(to_epoch_ms(c.creationDate) + 19800000) AS shifted RETURN date_part('hour', shifted) AS hour, count(*) |
| snb-sf0.1 | neug | custom/degrees/d3 | error | RuntimeError: Failed to execute query: MATCH (n:Post) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person) WITH n, count(x) AS d RETURN 'Post<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS  |
| snb-sf0.1 | neug | custom/math/m2 | error | RuntimeError: Failed to execute query: // Ladybug: round() needs an explicit digits argument; round(x, 0) = Neo4j round(x) (half up, x >= 0 here). MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) RET |
| snb-sf0.1 | neug | custom/math/m3 | error | RuntimeError: Failed to execute query: // Ladybug has no exp(): e^x is written with the power operator and the double constant e. MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) RETURN p.browserUsed AS b |
| snb-sf0.1 | neug | custom/math/m4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment) WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0 RETURN count(*) AS replies, sum(abs(c.length - m.length) / |
| snb-sf0.1 | neug | custom/strings/s1 | error | RuntimeError: Failed to execute query: MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) WHERE m.content =~ '.*[0-9]{4}.*' RETURN count(*) AS messages, count(DISTINCT p) AS creators . Error code: 3000 |
| snb-sf0.1 | neug | custom/strings/s2 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content =~ '(?i).*(war\|battle\|army\|empire).*' RETURN a.browserUsed AS browser, count( |
| snb-sf0.1 | neug | custom/strings/s3 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content STARTS WITH 'About '   AND (c.content CONTAINS ' of ' OR c.content ENDS WITH '.' |
| snb-sf0.1 | neug | custom/strings/s5 | error | RuntimeError: Failed to execute query: // Ladybug's substring is 1-based (Neo4j: 0-based): start 7 here = start 6 in the reference. MATCH (c:Comment) WHERE c.content STARTS WITH 'About ' WITH substrin |
| snb-sf0.1 | neug | custom/strings/s6 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person) WHERE (a.lastName + ', ' + a.firstName) < (b.lastName + ', ' + b.firstName)   AND (b.firstName + ' ' + b.lastName) CONTAINS  |
| snb-sf0.1 | neug | snb-interactive/ic1 | error | RuntimeError: Failed to execute query: MATCH (p:Person {id: $personId})-[path:KNOWS* SHORTEST 1..3]-(friend:Person {firstName: $firstName})        WHERE NOT p=friend        WITH min(length(path)) AS d |
| snb-sf0.1 | neug | snb-interactive/ic10 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})-[:KNOWS*2..2]-(friend:Person),        (friend)-[:IS_LOCATED_IN]->(city:City) WHERE NOT friend=person AND       NOT EXISTS { |
| snb-sf0.1 | neug | snb-interactive/ic12 | error | RuntimeError: Failed to execute query: // Q12. Expert search /* :params { personId: 10995116278009, tagClassName: "Monarch" } */ MATCH (tag:Tag)-[:HAS_TYPE\|IS_SUBCLASS_OF*0..]->(baseTagClass:TagClass |
| snb-sf0.1 | neug | snb-interactive/ic14 | error | RuntimeError: Failed to execute query: MATCH (person1:Person {id: $person1Id})-[path:KNOWS* ALL SHORTEST 1..30]-(person2:Person {id: $person2Id}) WITH list_concat(list_concat([person1.id], properties( |
| snb-sf0.1 | neug | snb-interactive/ic3 | error | RuntimeError: Failed to execute query: // Q3. Friends and friends of friends that have been to given countries /* :params {   personId: 6597069766734,   countryXName: "Angola",   countryYName: "Colomb |
| snb-sf0.1 | neug | snb-interactive/ic5 | error | RuntimeError: Failed to execute query: // Q5. New groups /* :params { personId: 6597069766734, minDate: 1288612800000 } */ MATCH (person:Person { id: $personId })-[:KNOWS*1..2]-(otherPerson) WHERE     |
| snb-sf0.1 | neug | snb-interactive/ic6 | error | RuntimeError: Failed to execute query: // Q6. Tag co-occurrence /* :params { personId: 4398046511333, tagName: "Carl_Gustaf_Emil_Mannerheim" } */ MATCH (knownTag:Tag { name: $tagName }) WITH knownTag. |
| snb-sf0.1 | neug | snb-interactive/ic7 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker:Person)     WITH liker, person, max(like.creationDate) AS likeT |
| snb-sf1 | neug | custom/boolean/b2 | error | RuntimeError: Failed to execute query: MATCH (p:Person)-[:LIKES]->(m:Post:Comment)-[:HAS_CREATOR]->(c:Person) WHERE (p.gender = c.gender) XOR (p.browserUsed = m.browserUsed) XOR (m.length > 100) RETUR |
| snb-sf1 | neug | custom/datetime/ts1 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts RETURN date_part('year', ts) AS year, date_part('month', ts) AS month, count(*) AS comment |
| snb-sf1 | neug | custom/datetime/ts2 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH c.creationDate AS ts, p.birthday AS b WITH date_part('dayofweek', ts) AS dow, date_part('week', ts) AS week, da |
| snb-sf1 | neug | custom/datetime/ts3 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH date_trunc('month', c.creationDate) AS month,      date_trunc('week', c.creationDate) AS week,      date_trunc( |
| snb-sf1 | neug | custom/datetime/ts4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH CAST(c.creationDate AS DATE) AS d, p.birthday AS b RETURN count(*) AS comments,        sum(d - b) AS sumAgeDays |
| snb-sf1 | neug | custom/datetime/ts6 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) WITH epoch_ms(to_epoch_ms(c.creationDate) + 19800000) AS shifted RETURN date_part('hour', shifted) AS hour, count(*) |
| snb-sf1 | neug | custom/degrees/d3 | error | RuntimeError: Failed to execute query: MATCH (n:Post) OPTIONAL MATCH (n)<-[:LIKES]-(x:Person) WITH n, count(x) AS d RETURN 'Post<-LIKES' AS degreeOf, count(*) AS nodes, avg(d) AS avgDegree, max(d) AS  |
| snb-sf1 | neug | custom/math/m2 | error | RuntimeError: Failed to execute query: // Ladybug: round() needs an explicit digits argument; round(x, 0) = Neo4j round(x) (half up, x >= 0 here). MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) RET |
| snb-sf1 | neug | custom/math/m3 | error | RuntimeError: Failed to execute query: // Ladybug has no exp(): e^x is written with the power operator and the double constant e. MATCH (c:Comment)-[:HAS_CREATOR]->(p:Person) RETURN p.browserUsed AS b |
| snb-sf1 | neug | custom/math/m4 | error | RuntimeError: Failed to execute query: MATCH (c:Comment)-[:REPLY_OF]->(m:Post:Comment) WHERE abs(c.length - m.length) <= sqrt(m.length) * 2.0 RETURN count(*) AS replies, sum(abs(c.length - m.length) / |
| snb-sf1 | neug | custom/strings/s1 | error | RuntimeError: Failed to execute query: MATCH (m:Post:Comment)-[:HAS_CREATOR]->(p:Person) WHERE m.content =~ '.*[0-9]{4}.*' RETURN count(*) AS messages, count(DISTINCT p) AS creators . Error code: 3000 |
| snb-sf1 | neug | custom/strings/s2 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content =~ '(?i).*(war\|battle\|army\|empire).*' RETURN a.browserUsed AS browser, count( |
| snb-sf1 | neug | custom/strings/s3 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person)<-[:HAS_CREATOR]-(c:Comment) WHERE c.content STARTS WITH 'About '   AND (c.content CONTAINS ' of ' OR c.content ENDS WITH '.' |
| snb-sf1 | neug | custom/strings/s5 | error | RuntimeError: Failed to execute query: // Ladybug's substring is 1-based (Neo4j: 0-based): start 7 here = start 6 in the reference. MATCH (c:Comment) WHERE c.content STARTS WITH 'About ' WITH substrin |
| snb-sf1 | neug | custom/strings/s6 | error | RuntimeError: Failed to execute query: MATCH (a:Person)-[:KNOWS]-(b:Person) WHERE (a.lastName + ', ' + a.firstName) < (b.lastName + ', ' + b.firstName)   AND (b.firstName + ' ' + b.lastName) CONTAINS  |
| snb-sf1 | neug | snb-interactive/ic1 | error | RuntimeError: Failed to execute query: MATCH (p:Person {id: $personId})-[path:KNOWS* SHORTEST 1..3]-(friend:Person {firstName: $firstName})        WHERE NOT p=friend        WITH min(length(path)) AS d |
| snb-sf1 | neug | snb-interactive/ic10 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})-[:KNOWS*2..2]-(friend:Person),        (friend)-[:IS_LOCATED_IN]->(city:City) WHERE NOT friend=person AND       NOT EXISTS { |
| snb-sf1 | neug | snb-interactive/ic12 | error | RuntimeError: Failed to execute query: // Q12. Expert search /* :params { personId: 10995116278009, tagClassName: "Monarch" } */ MATCH (tag:Tag)-[:HAS_TYPE\|IS_SUBCLASS_OF*0..]->(baseTagClass:TagClass |
| snb-sf1 | neug | snb-interactive/ic14 | error | RuntimeError: Failed to execute query: MATCH (person1:Person {id: $person1Id})-[path:KNOWS* ALL SHORTEST 1..30]-(person2:Person {id: $person2Id}) WITH list_concat(list_concat([person1.id], properties( |
| snb-sf1 | neug | snb-interactive/ic3 | error | RuntimeError: Failed to execute query: // Q3. Friends and friends of friends that have been to given countries /* :params {   personId: 6597069766734,   countryXName: "Angola",   countryYName: "Colomb |
| snb-sf1 | neug | snb-interactive/ic5 | error | RuntimeError: Failed to execute query: // Q5. New groups /* :params { personId: 6597069766734, minDate: 1288612800000 } */ MATCH (person:Person { id: $personId })-[:KNOWS*1..2]-(otherPerson) WHERE     |
| snb-sf1 | neug | snb-interactive/ic6 | error | RuntimeError: Failed to execute query: // Q6. Tag co-occurrence /* :params { personId: 4398046511333, tagName: "Carl_Gustaf_Emil_Mannerheim" } */ MATCH (knownTag:Tag { name: $tagName }) WITH knownTag. |
| snb-sf1 | neug | snb-interactive/ic7 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $personId})<-[:HAS_CREATOR]-(message:Post:Comment)<-[like:LIKES]-(liker:Person)     WITH liker, person, max(like.creationDate) AS likeT |
| finbench-sf0.1 | neug | finbench/tcr1 | error | RuntimeError: Failed to execute query: MATCH p = (account:Account {id: $id})-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Account) WITH p, othe |
| finbench-sf0.1 | neug | finbench/tcr10 | error | RuntimeError: Failed to execute query: MATCH (p1:Person {id: $pid1}), (p2:Person {id: $pid2}) OPTIONAL MATCH (p1)-[e1:INVEST]->(c1:Company) WHERE $startTime < e1.createTime AND e1.createTime < $endTim |
| finbench-sf0.1 | neug | finbench/tcr11 | error | RuntimeError: Failed to execute query: MATCH p = (p1:Person {id: $id})-[:GUARANTEE* TRAIL 1..30 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Person) WITH DISTINCT oth |
| finbench-sf0.1 | neug | finbench/tcr12 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(pAcc:Account)-[e2:TRANSFER]->(compAcc:Account)<-[:OWN]-(:Company) WHERE $startTime < e2.createTime AND e2.createTime < $ |
| finbench-sf0.1 | neug | finbench/tcr2 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(account:Account) MATCH p = (other:Account)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createT |
| finbench-sf0.1 | neug | finbench/tcr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id1})-[e1:TRANSFER]->(dst:Account {id: $id2}) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH DISTINCT src, dst MATCH |
| finbench-sf0.1 | neug | finbench/tcr5 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(src:Account) MATCH p = (src)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime |
| finbench-sf0.1 | neug | finbench/tcr6 | error | RuntimeError: Failed to execute query: MATCH (dstCard:Account {id: $id})<-[e2:WITHDRAW]-(mid:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold2 WITH mid |
| finbench-sf0.1 | neug | finbench/tcr7 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (src:Account)-[e1:TRANSFER]->(mid) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $th |
| finbench-sf0.1 | neug | finbench/tcr8 | error | RuntimeError: Failed to execute query: MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account) WHERE $startTime < d.createTime AND d.createTime < $endTime MATCH p = (src)-[:TRANSFER\|WITHDRAW* TRAIL 1. |
| finbench-sf0.1 | neug | finbench/tcr9 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (mid)<-[e1:DEPOSIT]-(:Loan) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold |
| finbench-sf0.1 | neug | finbench/tsr2 | error | RuntimeError: Failed to execute query: MATCH (acc:Account {id: $id}) OPTIONAL MATCH (acc)-[e1:TRANSFER]->(:Account) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH acc, count(e1) AS |
| finbench-sf0.1 | neug | finbench/tsr3 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id}) OPTIONAL MATCH (dst)<-[e2:TRANSFER]-(:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime WITH dst, count(e2) AS |
| finbench-sf0.1 | neug | finbench/tsr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id})-[e:TRANSFER]->(dst:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN dst.id AS  |
| finbench-sf0.1 | neug | finbench/tsr5 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id})<-[e:TRANSFER]-(src:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN src.id AS  |
| finbench-sf1 | neug | finbench/tcr1 | error | RuntimeError: Failed to execute query: MATCH p = (account:Account {id: $id})-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Account) WITH p, othe |
| finbench-sf1 | neug | finbench/tcr10 | error | RuntimeError: Failed to execute query: MATCH (p1:Person {id: $pid1}), (p2:Person {id: $pid2}) OPTIONAL MATCH (p1)-[e1:INVEST]->(c1:Company) WHERE $startTime < e1.createTime AND e1.createTime < $endTim |
| finbench-sf1 | neug | finbench/tcr11 | error | RuntimeError: Failed to execute query: MATCH p = (p1:Person {id: $id})-[:GUARANTEE* TRAIL 1..30 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime)]->(other:Person) WITH DISTINCT oth |
| finbench-sf1 | neug | finbench/tcr12 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(pAcc:Account)-[e2:TRANSFER]->(compAcc:Account)<-[:OWN]-(:Company) WHERE $startTime < e2.createTime AND e2.createTime < $ |
| finbench-sf1 | neug | finbench/tcr2 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(account:Account) MATCH p = (other:Account)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createT |
| finbench-sf1 | neug | finbench/tcr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id1})-[e1:TRANSFER]->(dst:Account {id: $id2}) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH DISTINCT src, dst MATCH |
| finbench-sf1 | neug | finbench/tcr5 | error | RuntimeError: Failed to execute query: MATCH (person:Person {id: $id})-[:OWN]->(src:Account) MATCH p = (src)-[:TRANSFER* TRAIL 1..3 (r, _ \| WHERE $startTime < r.createTime AND r.createTime < $endTime |
| finbench-sf1 | neug | finbench/tcr6 | error | RuntimeError: Failed to execute query: MATCH (dstCard:Account {id: $id})<-[e2:WITHDRAW]-(mid:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime AND e2.amount > $threshold2 WITH mid |
| finbench-sf1 | neug | finbench/tcr7 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (src:Account)-[e1:TRANSFER]->(mid) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $th |
| finbench-sf1 | neug | finbench/tcr8 | error | RuntimeError: Failed to execute query: MATCH (loan:Loan {id: $id})-[d:DEPOSIT]->(src:Account) WHERE $startTime < d.createTime AND d.createTime < $endTime MATCH p = (src)-[:TRANSFER\|WITHDRAW* TRAIL 1. |
| finbench-sf1 | neug | finbench/tcr9 | error | RuntimeError: Failed to execute query: MATCH (mid:Account {id: $id}) OPTIONAL MATCH (mid)<-[e1:DEPOSIT]-(:Loan) WHERE $startTime < e1.createTime AND e1.createTime < $endTime AND e1.amount > $threshold |
| finbench-sf1 | neug | finbench/tsr2 | error | RuntimeError: Failed to execute query: MATCH (acc:Account {id: $id}) OPTIONAL MATCH (acc)-[e1:TRANSFER]->(:Account) WHERE $startTime < e1.createTime AND e1.createTime < $endTime WITH acc, count(e1) AS |
| finbench-sf1 | neug | finbench/tsr3 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id}) OPTIONAL MATCH (dst)<-[e2:TRANSFER]-(:Account) WHERE $startTime < e2.createTime AND e2.createTime < $endTime WITH dst, count(e2) AS |
| finbench-sf1 | neug | finbench/tsr4 | error | RuntimeError: Failed to execute query: MATCH (src:Account {id: $id})-[e:TRANSFER]->(dst:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN dst.id AS  |
| finbench-sf1 | neug | finbench/tsr5 | error | RuntimeError: Failed to execute query: MATCH (dst:Account {id: $id})<-[e:TRANSFER]-(src:Account) WHERE $startTime < e.createTime AND e.createTime < $endTime AND e.amount > $threshold RETURN src.id AS  |
