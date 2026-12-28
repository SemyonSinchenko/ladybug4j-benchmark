#!/usr/bin/env python3
"""Deterministic generator of the temporal transaction graph (change 103, design D2).

Stdlib-only and integer-only: SplitMix64 is the only source of randomness and no floating-point
value reaches an output byte, so the same scale and seed give byte-identical CSV files on every
Python version and platform. Scale parameters and the seed come from the `temporal` section of
benchmark/harness/datasets/datasets-manifest.json; an unknown scale fails before any file is
written.

Usage:
    generate.py --scale tiny --out <directory>

Writes one header-less CSV file per table (owns_person.csv and owns_company.csv for the two
endpoint pairs of Owns) and planted.json with the exact planted pattern counts.
"""

from __future__ import annotations

import argparse
import bisect
import json
import sys
from datetime import datetime, timedelta
from pathlib import Path

# Vendored: the scale table lives next to this file (see README.md).
MANIFEST = Path(__file__).resolve().with_name("scales.json")

MASK = (1 << 64) - 1
GOLDEN = 0x9E3779B97F4A7C15
EPOCH = datetime(1970, 1, 1)
SECOND = 1_000_000
HOUR = 3600 * SECOND
DAY = 24 * HOUR
SPAN_START = (datetime(2024, 1, 1) - EPOCH) // timedelta(microseconds=1)
SPAN_END = (datetime(2024, 12, 31, 23, 59, 59) - EPOCH) // timedelta(microseconds=1)
CREATED_START = (datetime(2023, 12, 1) - EPOCH) // timedelta(microseconds=1)
CREATED_END = (datetime(2024, 11, 1) - EPOCH) // timedelta(microseconds=1)
CURRENCIES = ("USD", "EUR", "GBP", "CHF", "JPY")
CHANNELS = ("web", "mobile", "branch", "api")
# Zipf weights floor(2^ZIPF_BITS / k^1.1) with exponent 11/10, computed exactly in integers.
ZIPF_BITS = 40
REPEAT_PERCENT = 2
REPEAT_RING = 4096
OUT_DEGREE_CAP_PERCENT = 5
# Planted patterns per 10,000 accounts; every scale plants at least one of each, and at least
# one relay chain of every length.
PER_10K = {"fanIn": 5, "fanOut": 5, "relayChains": 10, "structuring": 10, "cycles": 5,
           "parallelPairs": 1}
BURST_MIN, BURST_MAX = 20, 30
PARALLEL_EDGES = 12
STRUCTURING_MIN, STRUCTURING_MAX = 5, 7
STRUCTURING_CENTS = (900_000, 999_999)
# 0.95^3 of the lowest start amount stays above 15,000.00, the class C per-edge amount filter.
RELAY_START_CENTS = (2_000_000, 5_000_000)


class UnknownScale(Exception):
    pass


class SplitMix64:
    """SplitMix64 with the finalizer of change 102's checksum (design D6)."""

    def __init__(self, seed: int) -> None:
        self.state = seed & MASK

    def next(self) -> int:
        self.state = (self.state + GOLDEN) & MASK
        return mix(self.state)

    def below(self, bound: int) -> int:
        """A uniform integer in [0, bound) by rejection, without modulo bias."""
        limit = (1 << 64) - ((1 << 64) % bound)
        while True:
            value = self.next()
            if value < limit:
                return value % bound

    def between(self, low: int, high: int) -> int:
        """A uniform integer in [low, high]."""
        return low + self.below(high - low + 1)


def mix(z: int) -> int:
    z ^= z >> 30
    z = (z * 0xBF58476D1CE4E5B9) & MASK
    z ^= z >> 27
    z = (z * 0x94D049BB133111EB) & MASK
    return z ^ (z >> 31)


def scale_seed(seed: int, scale: str) -> int:
    """The seed mixed with the FNV-1a hash of the scale name, so scales are independent."""
    fnv = 0xCBF29CE484222325
    for byte in scale.encode():
        fnv = ((fnv ^ byte) * 0x100000001B3) & MASK
    return mix(seed ^ fnv)


def integer_root(value: int, degree: int, guess: int) -> int:
    """floor(value ** (1 / degree)), corrected from `guess` in exact integer arithmetic."""
    root = max(guess, 0)
    while root ** degree > value:
        root -= 1
    while (root + 1) ** degree <= value:
        root += 1
    return root


def zipf_cumulative(count: int) -> list[int]:
    """Cumulative integer weights floor(2^ZIPF_BITS / k^1.1) for ranks k = 1..count."""
    total = 0
    cumulative = []
    numerator = 1 << (ZIPF_BITS * 10)
    for k in range(1, count + 1):
        # The float guess is within a unit of the exact root; integer_root makes it exact.
        weight = integer_root(numerator // k ** 11, 10, int(2.0 ** ZIPF_BITS / k ** 1.1))
        total += max(weight, 1)
        cumulative.append(total)
    return cumulative


def timestamp(micros: int) -> str:
    return (EPOCH + timedelta(microseconds=micros)).strftime("%Y-%m-%d %H:%M:%S.%f")


def decimal(cents: int) -> str:
    return f"{cents // 100}.{cents % 100:02d}"


def per_10k(accounts: int, kind: str) -> int:
    return max(3 if kind == "relayChains" else 1, accounts * PER_10K[kind] // 10_000)


def planted_counts(accounts: int) -> dict:
    """The planted pattern counts of a scale with `accounts` accounts, as planted.json and the
    manifest record them. Relay chain lengths cycle 2, 3, 4."""
    chains = per_10k(accounts, "relayChains")
    by_length = {str(length): len(range(length - 2, chains, 3)) for length in (2, 3, 4)}
    return {
        "parallelPairs": per_10k(accounts, "parallelPairs"),
        "parallelEdgesPerPair": PARALLEL_EDGES,
        "fanIn": per_10k(accounts, "fanIn"),
        "fanOut": per_10k(accounts, "fanOut"),
        "burstMinEdges": BURST_MIN,
        "relayChains": chains,
        "relayChainsByLength": by_length,
        "relayHopPairs": sum((int(length) - 1) * count for length, count in by_length.items()),
        "structuring": per_10k(accounts, "structuring"),
        "structuringMinEdges": STRUCTURING_MIN,
        "cycles": per_10k(accounts, "cycles"),
    }


class Writer:
    """Buffered CSV rows of one table, written in generation order with LF endings."""

    def __init__(self, path: Path) -> None:
        self.handle = path.open("w", newline="\n", encoding="utf-8")
        self.rows = 0

    def row(self, *fields: object) -> None:
        self.handle.write(",".join(str(field) for field in fields) + "\n")
        self.rows += 1

    def close(self) -> None:
        self.handle.close()


def scales() -> dict:
    return json.loads(MANIFEST.read_text())["temporal"]["scales"]


def generate(scale: str, out: Path, defined: dict | None = None) -> dict:
    """Writes the CSV files and planted.json of `scale` into `out`; returns planted.json."""
    defined = scales() if defined is None else defined
    if scale not in defined:
        raise UnknownScale(f"scale {scale!r} is not defined in the dataset manifest; defined "
                           f"scales: {', '.join(defined)}")
    params = defined[scale]
    accounts = params["accounts"]
    transfers = params["transfers"]
    rng = SplitMix64(scale_seed(params["seed"], scale))
    out.mkdir(parents=True, exist_ok=True)

    created = [rng.between(CREATED_START, CREATED_END - 1) for _ in range(accounts)]
    with (out / "account.csv").open("w", newline="\n") as handle:
        for account, at in enumerate(created):
            handle.write(f"{account},{timestamp(at)}\n")
    for table, key in (("person", "persons"), ("company", "companies"),
                       ("merchant", "merchants")):
        with (out / f"{table}.csv").open("w", newline="\n") as handle:
            handle.writelines(f"{index}\n" for index in range(params[key]))

    owners = owns(rng, out, accounts, params["persons"], params["companies"])
    signed_in(rng, out, created, owners, params["persons"])
    withdraw(rng, out, created, params["merchants"])
    counts = planted_counts(accounts)
    transfer_rows = transfer_table(rng, out, created, transfers, counts)
    planted = {"scale": scale, "seed": params["seed"], "planted": counts,
               "transferRows": transfer_rows}
    (out / "planted.json").write_text(json.dumps(planted, indent=2) + "\n")
    return planted


def owns(rng: SplitMix64, out: Path, accounts: int, persons: int, companies: int) -> list[int]:
    """Each account has one owner, a person three times in four; returns the person owner or -1."""
    by_person = Writer(out / "owns_person.csv")
    by_company = Writer(out / "owns_company.csv")
    owners = []
    for account in range(accounts):
        if rng.below(4) < 3:
            person = rng.below(persons)
            by_person.row(person, account)
            owners.append(person)
        else:
            by_company.row(rng.below(companies), account)
            owners.append(-1)
    by_person.close()
    by_company.close()
    return owners


def event_time(rng: SplitMix64, *created: int) -> int:
    return rng.between(max(SPAN_START, *created), SPAN_END)


def signed_in(rng: SplitMix64, out: Path, created: list[int], owners: list[int],
              persons: int) -> None:
    """Two sign-ins per account: its person owner (or a random person) and a random person."""
    writer = Writer(out / "signed_in.csv")
    for account, owner in enumerate(owners):
        first = owner if owner >= 0 else rng.below(persons)
        writer.row(first, account, timestamp(event_time(rng, created[account])))
        writer.row(rng.below(persons), account, timestamp(event_time(rng, created[account])))
    writer.close()


def withdraw(rng: SplitMix64, out: Path, created: list[int], merchants: int) -> None:
    writer = Writer(out / "withdraw.csv")
    for account in range(len(created)):
        writer.row(account, rng.below(merchants), timestamp(event_time(rng, created[account])),
                   decimal(rng.between(100, 500_000)))
    writer.close()


def transfer_table(rng: SplitMix64, out: Path, created: list[int], transfers: int,
                   counts: dict) -> int:
    """Background transfers, then the planted patterns of `counts`; returns the row count."""
    accounts = len(created)
    writer = Writer(out / "transfer.csv")

    def emit(source: int, target: int, at: int, cents: int) -> None:
        writer.row(source, target, timestamp(at), decimal(cents),
                   CURRENCIES[rng.below(len(CURRENCIES))], CHANNELS[rng.below(len(CHANNELS))])

    # Out-degree: Zipf over a seeded rank permutation, capped at 5% of the accounts.
    ranked = list(range(accounts))
    for i in range(accounts - 1, 0, -1):
        j = rng.below(i + 1)
        ranked[i], ranked[j] = ranked[j], ranked[i]
    cumulative = zipf_cumulative(accounts)
    cap = max(1, accounts * OUT_DEGREE_CAP_PERCENT // 100)
    degree = [0] * accounts
    ring: list[tuple[int, int]] = []
    for edge in range(transfers):
        if ring and rng.below(100) < REPEAT_PERCENT:
            source, target = ring[rng.below(len(ring))]
        else:
            while True:
                source = ranked[bisect.bisect_right(cumulative, rng.below(cumulative[-1]))]
                if degree[source] < cap:
                    break
            target = rng.below(accounts - 1)
            target += target >= source
            if len(ring) < REPEAT_RING:
                ring.append((source, target))
            else:
                ring[edge % REPEAT_RING] = (source, target)
        degree[source] += 1
        emit(source, target, event_time(rng, created[source], created[target]),
             rng.between(100, 2_000_000))

    def distinct(count: int, exclude: set[int] = frozenset()) -> list[int]:
        chosen: list[int] = []
        while len(chosen) < count:
            account = rng.below(accounts)
            if account not in exclude and account not in chosen:
                chosen.append(account)
        return chosen

    def start(span: int, *members: int) -> int:
        return rng.between(max(SPAN_START, *(created[m] for m in members)), SPAN_END - span)

    for _ in range(counts["parallelPairs"]):
        source, target = distinct(2)
        t0 = start(30 * DAY, source, target)
        for _ in range(PARALLEL_EDGES):
            emit(source, target, t0 + rng.below(30 * DAY), rng.between(100, 2_000_000))

    # Burst centers and structuring sources are distinct per kind, so a query grouping by that
    # account finds every planted instance as its own group.
    centers: set[int] = set()

    def center() -> int:
        account = distinct(1, centers)[0]
        centers.add(account)
        return account

    for _ in range(counts["fanIn"]):
        target = center()
        sources = distinct(rng.between(BURST_MIN, BURST_MAX), {target})
        t0 = start(HOUR, target, *sources)
        for source in sources:
            emit(source, target, t0 + rng.below(HOUR), rng.between(100, 2_000_000))
    centers = set()
    for _ in range(counts["fanOut"]):
        source = center()
        targets = distinct(rng.between(BURST_MIN, BURST_MAX), {source})
        t0 = start(HOUR, source, *targets)
        for target in targets:
            emit(source, target, t0 + rng.below(HOUR), rng.between(100, 2_000_000))

    # Relay chains: each hop forwards 95-99% of the previous amount 10 minutes to 5 hours later,
    # so a chain of four hops stays within 24 hours.
    # Chains share no account, so each starts a distinct path.
    relayed: set[int] = set()
    for chain in range(counts["relayChains"]):
        length = 2 + chain % 3
        members = distinct(length + 1, relayed)
        relayed.update(members)
        at = start(DAY, *members)
        cents = rng.between(*RELAY_START_CENTS)
        for hop in range(length):
            emit(members[hop], members[hop + 1], at, cents)
            at += rng.between(600 * SECOND, 5 * HOUR)
            cents = cents * rng.between(95, 99) // 100

    centers = set()
    for _ in range(counts["structuring"]):
        source = center()
        targets = [distinct(1, {source})[0]
                   for _ in range(rng.between(STRUCTURING_MIN, STRUCTURING_MAX))]
        day = start(2 * DAY, source, *targets) // DAY * DAY
        if day < max(SPAN_START, created[source], *(created[t] for t in targets)):
            day += DAY
        for target in targets:
            emit(source, target, day + rng.below(DAY), rng.between(*STRUCTURING_CENTS))

    for _ in range(counts["cycles"]):
        members = distinct(3)
        at = start(DAY, *members)
        cents = rng.between(*RELAY_START_CENTS)
        for hop in range(3):
            emit(members[hop], members[(hop + 1) % 3], at, cents)
            at += rng.between(600 * SECOND, 5 * HOUR)
            cents = cents * rng.between(95, 99) // 100
    writer.close()
    return writer.rows


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate the temporal transaction graph CSVs.")
    parser.add_argument("--scale", required=True)
    parser.add_argument("--out", required=True, type=Path)
    arguments = parser.parse_args()
    try:
        planted = generate(arguments.scale, arguments.out)
    except UnknownScale as failure:
        print(f"error: {failure}", file=sys.stderr)
        return 2
    print(f"wrote {arguments.out} ({planted['transferRows']} transfers)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
