"""Result correctness, outside timing.

Canonical form: columns by name (lower-cased), ints and integral decimals -> int (exact),
other decimals and floats -> float rounded to `digits` significant digits (integral floats
below 2**53 -> int), timestamps -> naive UTC, lists -> tuples,
rows sorted (multiset comparison) unless the query says order matters.
Empty results are equal regardless of column types (engines type them loosely).
"""

from __future__ import annotations

import datetime as dt
import decimal
import math
from pathlib import Path
from typing import Any

import pyarrow as pa
import pyarrow.parquet as pq

DIGITS = 9


def _norm(v: Any) -> Any:
    if v is None:
        return None
    if isinstance(v, bool):
        return v
    if isinstance(v, int):
        return v
    if isinstance(v, decimal.Decimal):
        if v.is_finite() and v == v.to_integral_value():
            return int(v)  # exact, also beyond 2**53 (an INT128 / DECIMAL(38,0) sum vs int64)
        v = float(v)
    if isinstance(v, float):
        if math.isnan(v):
            return "NaN"
        if v == int(v) and abs(v) < 2**53:
            return int(v)
        return float(f"{v:.{DIGITS}g}")
    if isinstance(v, dt.datetime):
        if v.tzinfo is not None:
            v = v.astimezone(dt.UTC).replace(tzinfo=None)
        return v.isoformat()
    if isinstance(v, dt.date):
        return v.isoformat()
    if isinstance(v, list | tuple):
        return tuple(_norm(x) for x in v)
    return v


def canonical(table: pa.Table, unordered: bool = True) -> tuple[list[str], list[tuple]]:
    names = sorted(c.lower() for c in table.column_names)
    by_lower = {c.lower(): c for c in table.column_names}
    cols = [[_norm(v) for v in table.column(by_lower[n]).to_pylist()] for n in names]
    rows = list(zip(*cols, strict=True)) if cols else []
    if unordered:
        rows.sort(key=lambda r: tuple((x is None, str(type(x)), str(x)) for x in r))
    return names, rows


def compare(got: pa.Table, ref: pa.Table, unordered: bool = True) -> str | None:
    """None if equal, else a short human-readable difference."""
    if got.num_rows == 0 and ref.num_rows == 0:
        return None
    gn, gr = canonical(got, unordered)
    rn, rr = canonical(ref, unordered)
    if gn != rn:
        return f"columns differ: {gn} vs {rn}"
    if len(gr) != len(rr):
        return f"row count {len(gr)} vs {len(rr)}"
    for i, (a, b) in enumerate(zip(gr, rr, strict=True)):
        if a != b:
            return f"row {i}: {a!r} vs {b!r}"[:500]
    return None


def compare_files(got: Path, ref: Path, unordered: bool = True) -> str | None:
    return compare(pq.read_table(got), pq.read_table(ref), unordered)


def lsqb_expected(expected_csv: Path) -> dict[tuple[str, str], int]:
    """(sf, query number) -> count, from LSQB's expected-output.csv (tab-separated)."""
    out = {}
    for line in expected_csv.read_text().splitlines():
        parts = line.split("\t")
        if len(parts) >= 6:
            out[(parts[2], parts[3])] = int(parts[5])
    return out
