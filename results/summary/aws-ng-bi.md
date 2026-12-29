# Run `aws-ng-bi`

- Host: m7a.4xlarge — AMD EPYC 9R14, 16 CPUs, 61.4 GiB, Ubuntu 24.04.5 LTS, kernel 7.0.0-1021-aws
- Profile `aws-m7a-4xlarge`, limits `{'name': 'default', 'MemoryMax': '56G', 'MemorySwapMax': '0'}`
- Suite: {'rounds': 5, 'warmup': {}, 'timeout_s': 300.0, 'measure_budget_s': 300.0, 'drop_caches': True}
- Engine versions: {'neug': '0.4.1'}
- Git: {'sha': '052c93f176420b2613ce62916f1d5edb156a075e', 'dirty': True}

Cells: median latency in ms per query (mean over parameter bindings, median over measured rounds). `✗` = result differs from the reference (struck-through time is not comparable). `?` = unchecked (the reference engine produced no result). `n/i` = not implemented for that engine; `n/s` = engine lacks the capability (e.g. no out-of-core execution).

## snb-sf0.1 — snb-bi

| query | neug |
|---|---:|
| bi1 | 42.7 ? |
| bi2 | error |
| bi3 | 2.9 ? |
| bi4 | error |
| bi5 | 0.1 ? |
| bi6 | 10.8 ? |
| bi7 | error |
| bi8 | error |
| bi9 | 44.8 ? |
| bi10 | error |
| bi11 | 4.9 ? |
| bi12 | 72.5 ? |
| bi13 | error |
| bi14 | error |
| bi15 | error |
| bi16 | 570.9 ? |
| bi17 | error |
| bi18 | 6.5 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## snb-sf1 — snb-bi

| query | neug |
|---|---:|
| bi1 | 362.5 ? |
| bi2 | error |
| bi3 | 41.2 ? |
| bi4 | error |
| bi5 | 0.5 ? |
| bi6 | 358.1 ? |
| bi7 | error |
| bi8 | error |
| bi9 | 376.1 ? |
| bi10 | error |
| bi11 | 71.2 ? |
| bi12 | 1.18s ? |
| bi13 | error |
| bi14 | error |
| bi15 | error |
| bi16 | 5.01s ? |
| bi17 | error |
| bi18 | 187.3 ? |
| bi19 | error |
| bi20 | error |
| **speedup vs neo4j-community** (geomean, n) | – |

## Failures and mismatches

| dataset | engine | query | status | detail |
|---|---|---|---|---|
| snb-sf0.1 | neug | snb-bi/bi10 | error | RuntimeError: Failed to execute query: // Q10. Experts in social circle // Requires the Neo4j APOC library // [lb4j edit] APOC is not installed: the two apoc.path.subgraphNodes calls (set // differenc |
| snb-sf0.1 | neug | snb-bi/bi13 | error | RuntimeError: Failed to execute query: // Q13. Zombies in a country /* :params { country: 'France', endDate: datetime('2013-01-01') } */ MATCH (country:Country {name: $country})<-[:IS_PART_OF]-(:City) |
| snb-sf0.1 | neug | snb-bi/bi14 | error | RuntimeError: Failed to execute query: // Q14. International dialog /* :params { country1: 'Chile', country2: 'Argentina' } */ MATCH   (country1:Country {name: $country1})<-[:IS_PART_OF]-(city1:City)< |
| snb-sf0.1 | neug | snb-bi/bi15 | error | RuntimeError: Failed to execute query: // Q15. Weighted interaction paths // Requires the Neo4j Graph Data Science library /* :params {     person1Id: 14,     person2Id: 16,     startDate: datetime('2 |
| snb-sf0.1 | neug | snb-bi/bi17 | error | RuntimeError: Failed to execute query: // Q17. Information propagation analysis // ladybug override: no undirected `<-[]->` syntax (HAS_MEMBER is Forum->Person) and no // relationship-isomorphic match |
| snb-sf0.1 | neug | snb-bi/bi19 | error | RuntimeError: Failed to execute query: // Q19. Interaction path between cities // Requires the Neo4j Graph Data Science library /* :params { city1Id: 669, city2Id: 648 } */ MATCH   (person1:Person)-[: |
| snb-sf0.1 | neug | snb-bi/bi2 | error | RuntimeError: Failed to execute query: // Q2. Tag evolution /* :params { date: datetime('2012-06-01'), tagClass: 'MusicalArtist' } */ MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass}) // wind |
| snb-sf0.1 | neug | snb-bi/bi20 | error | RuntimeError: Failed to execute query: // Q20. Recruitment // Requires the Neo4j Graph Data Science library /* :params { company: 'Falcon_Air', person2Id: 66 } */ MATCH   (company:Company {name: $comp |
| snb-sf0.1 | neug | snb-bi/bi4 | error | RuntimeError: Failed to execute query: // Q4. Top message creators in a country // ladybug override: no CALL { ... UNION ALL ... } subqueries. Rewritten with identical results: // top forums = top 100 |
| snb-sf0.1 | neug | snb-bi/bi7 | error | RuntimeError: Failed to execute query: // Q7. Related Topics /* :params { tag: 'Enrique_Iglesias' } */ MATCH   (tag:Tag {name: $tag})<-[:HAS_TAG]-(message:Post:Comment),   (message)<-[:REPLY_OF]-(comm |
| snb-sf0.1 | neug | snb-bi/bi8 | error | RuntimeError: Failed to execute query: // Q8. Central Person for a Tag /* :params { tag: 'Che_Guevara', startDate: datetime('2011-07-20'), endDate: datetime('2011-07-25') } */ MATCH (tag:Tag {name: $t |
| snb-sf1 | neug | snb-bi/bi10 | error | RuntimeError: Failed to execute query: // Q10. Experts in social circle // Requires the Neo4j APOC library // [lb4j edit] APOC is not installed: the two apoc.path.subgraphNodes calls (set // differenc |
| snb-sf1 | neug | snb-bi/bi13 | error | RuntimeError: Failed to execute query: // Q13. Zombies in a country /* :params { country: 'France', endDate: datetime('2013-01-01') } */ MATCH (country:Country {name: $country})<-[:IS_PART_OF]-(:City) |
| snb-sf1 | neug | snb-bi/bi14 | error | RuntimeError: Failed to execute query: // Q14. International dialog /* :params { country1: 'Chile', country2: 'Argentina' } */ MATCH   (country1:Country {name: $country1})<-[:IS_PART_OF]-(city1:City)< |
| snb-sf1 | neug | snb-bi/bi15 | error | RuntimeError: Failed to execute query: // Q15. Weighted interaction paths // Requires the Neo4j Graph Data Science library /* :params {     person1Id: 14,     person2Id: 16,     startDate: datetime('2 |
| snb-sf1 | neug | snb-bi/bi17 | error | RuntimeError: Failed to execute query: // Q17. Information propagation analysis // ladybug override: no undirected `<-[]->` syntax (HAS_MEMBER is Forum->Person) and no // relationship-isomorphic match |
| snb-sf1 | neug | snb-bi/bi19 | error | RuntimeError: Failed to execute query: // Q19. Interaction path between cities // Requires the Neo4j Graph Data Science library /* :params { city1Id: 669, city2Id: 648 } */ MATCH   (person1:Person)-[: |
| snb-sf1 | neug | snb-bi/bi2 | error | RuntimeError: Failed to execute query: // Q2. Tag evolution /* :params { date: datetime('2012-06-01'), tagClass: 'MusicalArtist' } */ MATCH (tag:Tag)-[:HAS_TYPE]->(:TagClass {name: $tagClass}) // wind |
| snb-sf1 | neug | snb-bi/bi20 | error | RuntimeError: Failed to execute query: // Q20. Recruitment // Requires the Neo4j Graph Data Science library /* :params { company: 'Falcon_Air', person2Id: 66 } */ MATCH   (company:Company {name: $comp |
| snb-sf1 | neug | snb-bi/bi4 | error | RuntimeError: Failed to execute query: // Q4. Top message creators in a country // ladybug override: no CALL { ... UNION ALL ... } subqueries. Rewritten with identical results: // top forums = top 100 |
| snb-sf1 | neug | snb-bi/bi7 | error | RuntimeError: Failed to execute query: // Q7. Related Topics /* :params { tag: 'Enrique_Iglesias' } */ MATCH   (tag:Tag {name: $tag})<-[:HAS_TAG]-(message:Post:Comment),   (message)<-[:REPLY_OF]-(comm |
| snb-sf1 | neug | snb-bi/bi8 | error | RuntimeError: Failed to execute query: // Q8. Central Person for a Tag /* :params { tag: 'Che_Guevara', startDate: datetime('2011-07-20'), endDate: datetime('2011-07-25') } */ MATCH (tag:Tag {name: $t |
