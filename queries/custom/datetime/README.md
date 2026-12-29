# custom/datetime

Date / time functions evaluated on every row of one large scan: all Comments with their
creator (`Comment -HAS_CREATOR-> Person`, ~150 k rows at SF0.1, ~2 M at SF1, the same
pattern as the math ladder m7-m10), aggregated to a few rows. The graph part is trivial; the
time goes into the temporal expressions. Inputs: `Comment.creationDate` and
`Person.creationDate` (timestamps), `Person.birthday` (DATE). Runs on `snb`; reference
neo4j-community.

| id | what it isolates |
|----|------------------|
| ts1 | extract year / month / day / hour / minute; grouped by year and month |
| ts2 | ISO day of week (1 = Monday) and ISO week of a timestamp, day of week of a DATE |
| ts3 | truncate a timestamp to month and to week (Monday), a DATE to month; count distinct |
| ts4 | timestamp -> DATE, DATE - DATE in days (creator's age), month / day equality |
| ts5 | add / subtract day and hour intervals on both sides of a predicate and in a CASE |
| ts6 | timestamp -> epoch ms -> timestamp (shifted by +05:30), grouped by hour of the result |
| ts7 | window filters against TIMESTAMP and DATE literals (OR of three windows) |

Exact decimal arithmetic is `custom/decimal`; time-respecting paths are `custom/temporal`.
See NOTES.md for the ports and engine gaps.
