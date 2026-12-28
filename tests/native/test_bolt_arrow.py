"""lb4j_bolt against a live Neo4j. Skipped unless LB4J_NEO4J_URI is set, e.g.

    LB4J_NEO4J_URI=bolt://localhost:7687 LB4J_NEO4J_USER=neo4j LB4J_NEO4J_PASSWORD=... \
        uv run pytest -m neo4j
"""

import datetime as dt
import os

import pyarrow as pa
import pytest

pytestmark = pytest.mark.neo4j

URI = os.environ.get("LB4J_NEO4J_URI")
if not URI:
    pytest.skip("LB4J_NEO4J_URI not set", allow_module_level=True)

from lb4j_bolt import BoltClient, BoltError  # noqa: E402


@pytest.fixture(scope="module")
def client() -> BoltClient:
    return BoltClient(
        URI, os.environ.get("LB4J_NEO4J_USER", "neo4j"), os.environ["LB4J_NEO4J_PASSWORD"]
    )


def test_scalar_types_and_nulls(client: BoltClient) -> None:
    t = client.query_arrow(
        "UNWIND range(1, 3) AS i RETURN i AS b, i * 0.5 AS a, toString(i) AS s, "
        "i % 2 = 0 AS f, CASE WHEN i > 1 THEN i END AS late, null AS none, "
        "date('2020-01-0' + toString(i)) AS d, "
        "datetime('2020-01-01T10:00:00+02:00') AS ts, localdatetime('2020-01-01T10:00') AS lts"
    )
    assert t.column_names == sorted(t.column_names)  # ordered by name
    assert t.schema.field("b").type == pa.int64()
    assert t.schema.field("a").type == pa.float64()
    assert t.schema.field("s").type == pa.string()
    assert t.schema.field("f").type == pa.bool_()
    assert t.schema.field("none").type == pa.null()
    assert t.schema.field("ts").type == pa.timestamp("ns", tz="UTC")
    assert t.schema.field("lts").type == pa.timestamp("ns")
    assert t.column("late").to_pylist() == [None, 2, 3]
    assert t.column("d").to_pylist()[0] == dt.date(2020, 1, 1)
    assert t.column("ts").to_pylist()[0].hour == 8


def test_integer_encodings(client: BoltClient) -> None:
    # Bolt TINY_INT covers -16..127; upstream neo4rs 0.8.1 decoded -1 as 255 (vendored fix).
    vals = [-(2**63), -(2**31) - 1, -129, -17, -16, -1, 0, 127, 128, 255, 2**31, 2**63 - 1]
    q = "UNWIND $v AS x RETURN x"
    assert client.query_arrow(q, {"v": vals}).column("x").to_pylist() == vals
    assert client.query_arrow("RETURN -1 AS a, -16 AS b").to_pylist() == [{"a": -1, "b": -16}]


def test_params(client: BoltClient) -> None:
    t = client.query_arrow(
        "RETURN $i AS i, $b AS b, $s AS s, size($l) AS n, $m.k AS k",
        {"i": 7, "b": True, "s": "x", "l": [1, 2, 3], "m": {"k": 1.5}},
    )
    assert t.to_pylist() == [{"b": True, "i": 7, "k": 1.5, "n": 3, "s": "x"}]


def test_empty_and_drain(client: BoltClient) -> None:
    assert client.query_arrow("UNWIND [] AS x RETURN x").num_rows == 0
    assert client.query_drain("UNWIND range(1, 1000) AS x RETURN x") == 1000


def test_lists(client: BoltClient) -> None:
    t = client.query_arrow(
        "UNWIND [[1, 2], null, [], [3]] AS l RETURN l, [x IN coalesce(l, []) | toString(x)] AS s"
    )
    assert t.schema.field("l").type == pa.list_(pa.int64())
    assert t.column("l").to_pylist() == [[1, 2], None, [], [3]]
    assert t.column("s").to_pylist() == [["1", "2"], [], [], ["3"]]


def test_temporal_params(client: BoltClient) -> None:
    aware = dt.datetime(2020, 1, 1, 10, 0, tzinfo=dt.UTC)
    t = client.query_arrow(
        "RETURN $d AS d, $ts.hour AS h, $lts.minute AS m, $ts > datetime('2019-01-01') AS later",
        {"d": dt.date(2020, 1, 2), "ts": aware, "lts": dt.datetime(2020, 1, 1, 10, 30)},
    )
    assert t.to_pylist() == [{"d": dt.date(2020, 1, 2), "h": 10, "later": True, "m": 30}]


@pytest.mark.parametrize(
    "query",
    ["MATCH (n) RETURN n LIMIT 1", "UNWIND [1, 'a'] AS x RETURN x", "THIS IS NOT CYPHER"],
)
def test_errors(client: BoltClient, query: str) -> None:
    client.execute("MERGE (:LbTestNode)")
    with pytest.raises(BoltError):
        client.query_arrow(query)
