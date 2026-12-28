"""Warm-up policy — identical for every engine.

A *round* runs every parameter binding of a query once. Warm-up runs rounds until
the last `window` round times have a coefficient of variation <= `cv`, or
`max_rounds` / `budget_s` is reached (always >= `min_rounds`). JVM engines simply
need more rounds to satisfy the same criterion.
"""

from __future__ import annotations

import statistics
from dataclasses import dataclass


@dataclass(frozen=True)
class WarmupPolicy:
    min_rounds: int = 1
    max_rounds: int = 10
    window: int = 3
    cv: float = 0.05
    budget_s: float = 60.0

    def done(self, rounds_ns: list[int]) -> bool:
        n = len(rounds_ns)
        if n < self.min_rounds:
            return False
        if n >= self.max_rounds or sum(rounds_ns) / 1e9 >= self.budget_s:
            return True
        if n < self.window:
            return False
        last = rounds_ns[-self.window :]
        mean = statistics.fmean(last)
        return mean == 0 or statistics.pstdev(last) / mean <= self.cv
