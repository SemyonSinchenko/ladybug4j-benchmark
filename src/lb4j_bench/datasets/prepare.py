"""Download pre-generated LDBC data sets and convert them to the canonical layout.

    lb4j-bench data prepare lsqb 0.1        -> data/canonical/lsqb-sf0.1
    lb4j-bench data prepare snb 1           -> data/canonical/snb-sf1
    lb4j-bench data prepare finbench 1      -> data/canonical/finbench-sf1
    lb4j-bench data prepare temporal 10     -> data/canonical/temporal-sf10 (generated)

`temporal` is not downloaded: the vendored deterministic generator
(lb4j_bench/datasets/temporal/) writes its CSVs; its scale factor is millions of transfers.

Untimed setup. Uses DuckDB for CSV -> Parquet conversion. Raw downloads go to
data/raw/<dataset>-sf<SF>/ (untrusted input: only parsed as CSV, never executed).
"""

from __future__ import annotations

import shutil
import subprocess
from collections.abc import Callable
from pathlib import Path

import duckdb

from lb4j_bench.datasets.schema import EdgeTable, GraphSchema, NodeTable

URLS = {
    "lsqb": "https://datasets.ldbcouncil.org/lsqb/social-network-sf{sf}-projected-fk.tar.zst",
    "snb": "https://datasets.ldbcouncil.org/bi-pre-audit/bi-sf{sf}-composite-merged-fk.tar.zst",
    "finbench": "https://tugraph-web.oss-cn-beijing.aliyuncs.com/tugraph/datasets/finbench/v0.2.0/sf{sf}/sf{sf}.tar.xz",
}
# temporal scale factor (millions of transfers) -> generator scale name
TEMPORAL_SCALES = {"0.002": "tiny", "1": "small", "10": "medium", "100": "large"}
BI_PARAMS_URL = "https://datasets.ldbcouncil.org/snb-bi/ldbc-snb-bi-parameters-sf1-to-sf30000.zip"


def dataset_name(family: str, sf: str) -> str:
    return f"{family}-sf{sf}"


def fetch(family: str, sf: str, data_dir: Path) -> Path:
    raw = data_dir / "raw" / dataset_name(family, sf)
    if (raw / ".done").exists():
        return raw
    if raw.exists():
        shutil.rmtree(raw)
    raw.mkdir(parents=True)
    if family == "temporal":
        from lb4j_bench.datasets.temporal.generate import generate

        print(f"[generate] temporal scale {TEMPORAL_SCALES[sf]}", flush=True)
        generate(TEMPORAL_SCALES[sf], raw)
        (raw / ".done").touch()
        return raw
    url = URLS[family].format(sf=sf)
    decomp = "unzstd" if url.endswith(".zst") else "xz -d"
    print(f"[fetch] {url}", flush=True)
    subprocess.run(
        f"curl -fsSL --retry 3 '{url}' | tar -x --no-same-owner "
        f"--use-compress-program='{decomp}' -C '{raw}'",
        shell=True,
        check=True,
    )
    (raw / ".done").touch()
    return raw


# ---------------------------------------------------------------- helpers


def _logical(duck_type: str) -> str:
    t = duck_type.upper()
    if t in ("BIGINT", "HUGEINT", "UBIGINT"):
        return "int64"
    if t in ("INTEGER", "SMALLINT", "TINYINT", "UINTEGER", "USMALLINT", "UTINYINT"):
        return "int32"
    if t in ("DOUBLE", "FLOAT"):
        return "float64"
    if t.startswith("DECIMAL"):
        return t.lower()
    if t == "VARCHAR":
        return "string"
    if t == "BOOLEAN":
        return "bool"
    if t == "DATE":
        return "date"
    if t.startswith("TIMESTAMP"):
        return "timestamp"
    if t == "VARCHAR[]":
        return "string[]"
    raise ValueError(f"unsupported column type {duck_type}")


class Writer:
    """Runs SELECTs into parquet files and records the schema."""

    def __init__(self, family: str, sf: str, out: Path):
        self.family, self.sf, self.out = family, sf, out
        self.nodes: list[NodeTable] = []
        self.edges: list[EdgeTable] = []
        self.con = duckdb.connect()
        self.con.execute("SET TimeZone = 'UTC'")
        for d in ("nodes", "edges", "params"):
            (out / d).mkdir(parents=True, exist_ok=True)

    def _copy(self, sql: str, rel: str) -> dict[str, str]:
        path = self.out / rel
        self.con.execute(
            f"COPY ({sql}) TO '{path}' (FORMAT parquet, COMPRESSION zstd, ROW_GROUP_SIZE 122880)"
        )
        desc = self.con.execute(f"DESCRIBE SELECT * FROM read_parquet('{path}')").fetchall()
        cols = {name: _logical(typ) for name, typ, *_ in desc}
        if any(t.startswith("decimal(") for t in cols.values()):
            # Ladybug cannot read Parquet DECIMAL; it gets a header-less CSV twin (schema.py)
            self.con.execute(
                f"COPY (SELECT * FROM read_parquet('{path}')) TO '{path.with_suffix('.csv')}' "
                "(HEADER false, DELIMITER ',')"
            )
        return cols

    def node(self, label: str, sql: str, extra_labels: tuple[str, ...] = ()) -> None:
        rel = f"nodes/{label}.parquet"
        cols = self._copy(f"SELECT * FROM ({sql}) ORDER BY id", rel)
        assert "id" in cols, label
        self.nodes.append(NodeTable(label, rel, cols, extra_labels))
        print(f"[node] {label}: {self.count(rel)} rows", flush=True)

    def edge(self, type_: str, src: str, dst: str, sql: str) -> None:
        rel = f"edges/{src}_{type_}_{dst}.parquet"
        cols = self._copy(f"SELECT * FROM ({sql}) ORDER BY src, dst", rel)
        assert list(cols)[:2] == ["src", "dst"], (type_, cols)
        props = {k: v for k, v in cols.items() if k not in ("src", "dst")}
        self.edges.append(EdgeTable(type_, src, dst, rel, props))
        print(f"[edge] ({src})-[{type_}]->({dst}): {self.count(rel)} rows", flush=True)

    def params(self, name: str, sql: str) -> None:
        self._copy(sql, f"params/{name}.parquet")

    def count(self, rel: str) -> int:
        return self.con.execute(f"SELECT count(*) FROM '{self.out / rel}'").fetchall()[0][0]

    def finish(self) -> GraphSchema:
        s = GraphSchema(self.family, self.sf, tuple(self.nodes), tuple(self.edges))
        s.save(self.out)
        return s


def _csv(path: Path | str, **opts: str) -> str:
    opts = {"delim": "'|'", "header": "true", **opts}
    return f"read_csv('{path}', " + ", ".join(f"{k}={v}" for k, v in opts.items()) + ")"


# ---------------------------------------------------------------- LSQB


def _upper_snake(camel: str) -> str:
    return "".join("_" + c if c.isupper() else c.upper() for c in camel).lstrip("_")


def convert_lsqb(raw: Path, w: Writer) -> None:
    d = next(raw.glob("social-network-sf*-projected-fk"))
    messages = {"Post", "Comment"}
    places = {"City", "Country", "Continent"}
    orgs = {"Company", "University"}
    for f in sorted(d.glob("*.csv")):
        parts = f.stem.split("_")
        if len(parts) == 1:
            label = parts[0]
            extra = (
                ("Message",)
                if label in messages
                else ("Place",)
                if label in places
                else ("Organisation",)
                if label in orgs
                else ()
            )
            w.node(
                label,
                f"SELECT column0::BIGINT AS id FROM {_csv(f, header='false', skip='1')}",
                extra,
            )
        else:
            src, rel, dst = parts
            type_ = _upper_snake(rel)
            w.edge(
                type_,
                src,
                dst,
                f"SELECT column0::BIGINT AS src, column1::BIGINT AS dst "
                f"FROM {_csv(f, header='false', skip='1')}",
            )


# ---------------------------------------------------------------- SNB (BI initial snapshot)


def convert_snb(raw: Path, w: Writer) -> None:
    root = next(raw.glob("*/graphs/csv/bi/composite-merged-fk/initial_snapshot"))

    def t(name: str) -> str:
        sub = "static" if name in ("Organisation", "Place", "Tag", "TagClass") else "dynamic"
        return _csv(root / sub / name / "part-*.csv*")

    ts = "creationDate::TIMESTAMPTZ::TIMESTAMP AS creationDate"
    w.node(
        "Person",
        f"SELECT id::BIGINT AS id, firstName, lastName, gender, birthday::DATE AS birthday, {ts}, "
        "locationIP, browserUsed, string_split(language, ';') AS speaks, "
        f"string_split(email, ';') AS email FROM {t('Person')}",
    )
    w.node("Forum", f"SELECT id::BIGINT AS id, title, {ts} FROM {t('Forum')}")
    w.node(
        "Post",
        f"SELECT id::BIGINT AS id, imageFile, locationIP, browserUsed, language, content, "
        f"length::INTEGER AS length, {ts} FROM {t('Post')}",
        ("Message",),
    )
    w.node(
        "Comment",
        f"SELECT id::BIGINT AS id, locationIP, browserUsed, content, length::INTEGER AS length, "
        f"{ts} FROM {t('Comment')}",
        ("Message",),
    )
    for lbl in ("Tag", "TagClass"):
        w.node(lbl, f"SELECT id::BIGINT AS id, name, url FROM {t(lbl)}")
    for lbl in ("City", "Country", "Continent"):
        w.node(
            lbl,
            f"SELECT id::BIGINT AS id, name, url FROM {t('Place')} WHERE type = '{lbl}'",
            ("Place",),
        )
    for lbl in ("Company", "University"):
        w.node(
            lbl,
            f"SELECT id::BIGINT AS id, name, url FROM {t('Organisation')} WHERE type = '{lbl}'",
            ("Organisation",),
        )

    def e(type_: str, src: str, dst: str, sel: str, frm: str, where: str = "true") -> None:
        w.edge(type_, src, dst, f"SELECT {sel} FROM {frm} WHERE {where}")

    # many-to-many files
    e(
        "KNOWS",
        "Person",
        "Person",
        f"Person1Id::BIGINT AS src, Person2Id::BIGINT AS dst, {ts}",
        t("Person_knows_Person"),
    )
    e(
        "HAS_INTEREST",
        "Person",
        "Tag",
        # header is PersonId|TagId at SF0.1 but personId|interestId at SF1: read positionally
        "column1::BIGINT AS src, column2::BIGINT AS dst",
        _csv(
            root / "dynamic" / "Person_hasInterest_Tag" / "part-*.csv*",
            header="false",
            skip="1",
            columns="{'column0': 'VARCHAR', 'column1': 'VARCHAR', 'column2': 'VARCHAR'}",
        ),
    )
    e(
        "LIKES",
        "Person",
        "Post",
        f"PersonId::BIGINT AS src, PostId::BIGINT AS dst, {ts}",
        t("Person_likes_Post"),
    )
    e(
        "LIKES",
        "Person",
        "Comment",
        f"PersonId::BIGINT AS src, CommentId::BIGINT AS dst, {ts}",
        t("Person_likes_Comment"),
    )
    e(
        "STUDY_AT",
        "Person",
        "University",
        "PersonId::BIGINT AS src, UniversityId::BIGINT AS dst, classYear::INTEGER AS classYear",
        t("Person_studyAt_University"),
    )
    e(
        "WORK_AT",
        "Person",
        "Company",
        "PersonId::BIGINT AS src, CompanyId::BIGINT AS dst, workFrom::INTEGER AS workFrom",
        t("Person_workAt_Company"),
    )
    e(
        "HAS_MEMBER",
        "Forum",
        "Person",
        f"ForumId::BIGINT AS src, PersonId::BIGINT AS dst, {ts}",
        t("Forum_hasMember_Person"),
    )
    e(
        "HAS_TAG",
        "Forum",
        "Tag",
        "ForumId::BIGINT AS src, TagId::BIGINT AS dst",
        t("Forum_hasTag_Tag"),
    )
    e("HAS_TAG", "Post", "Tag", "PostId::BIGINT AS src, TagId::BIGINT AS dst", t("Post_hasTag_Tag"))
    e(
        "HAS_TAG",
        "Comment",
        "Tag",
        "CommentId::BIGINT AS src, TagId::BIGINT AS dst",
        t("Comment_hasTag_Tag"),
    )
    # foreign-key columns
    e(
        "IS_LOCATED_IN",
        "Person",
        "City",
        "id::BIGINT AS src, LocationCityId::BIGINT AS dst",
        t("Person"),
    )
    e(
        "HAS_MODERATOR",
        "Forum",
        "Person",
        "id::BIGINT AS src, ModeratorPersonId::BIGINT AS dst",
        t("Forum"),
        "ModeratorPersonId IS NOT NULL",
    )
    e(
        "CONTAINER_OF",
        "Forum",
        "Post",
        "ContainerForumId::BIGINT AS src, id::BIGINT AS dst",
        t("Post"),
    )
    e(
        "HAS_CREATOR",
        "Post",
        "Person",
        "id::BIGINT AS src, CreatorPersonId::BIGINT AS dst",
        t("Post"),
    )
    e(
        "IS_LOCATED_IN",
        "Post",
        "Country",
        "id::BIGINT AS src, LocationCountryId::BIGINT AS dst",
        t("Post"),
    )
    e(
        "HAS_CREATOR",
        "Comment",
        "Person",
        "id::BIGINT AS src, CreatorPersonId::BIGINT AS dst",
        t("Comment"),
    )
    e(
        "IS_LOCATED_IN",
        "Comment",
        "Country",
        "id::BIGINT AS src, LocationCountryId::BIGINT AS dst",
        t("Comment"),
    )
    e(
        "REPLY_OF",
        "Comment",
        "Post",
        "id::BIGINT AS src, ParentPostId::BIGINT AS dst",
        t("Comment"),
        "ParentPostId IS NOT NULL",
    )
    e(
        "REPLY_OF",
        "Comment",
        "Comment",
        "id::BIGINT AS src, ParentCommentId::BIGINT AS dst",
        t("Comment"),
        "ParentCommentId IS NOT NULL",
    )
    e(
        "IS_PART_OF",
        "City",
        "Country",
        "id::BIGINT AS src, PartOfPlaceId::BIGINT AS dst",
        t("Place"),
        "type = 'City'",
    )
    e(
        "IS_PART_OF",
        "Country",
        "Continent",
        "id::BIGINT AS src, PartOfPlaceId::BIGINT AS dst",
        t("Place"),
        "type = 'Country'",
    )
    e(
        "IS_LOCATED_IN",
        "University",
        "City",
        "id::BIGINT AS src, LocationPlaceId::BIGINT AS dst",
        t("Organisation"),
        "type = 'University'",
    )
    e(
        "IS_LOCATED_IN",
        "Company",
        "Country",
        "id::BIGINT AS src, LocationPlaceId::BIGINT AS dst",
        t("Organisation"),
        "type = 'Company'",
    )
    e("HAS_TYPE", "Tag", "TagClass", "id::BIGINT AS src, TypeTagClassId::BIGINT AS dst", t("Tag"))
    e(
        "IS_SUBCLASS_OF",
        "TagClass",
        "TagClass",
        "id::BIGINT AS src, SubclassOfTagClassId::BIGINT AS dst",
        t("TagClass"),
        "SubclassOfTagClassId IS NOT NULL",
    )
    _bi_params(raw, w)


def _bi_params(raw: Path, w: Writer) -> None:
    """Official LDBC SNB BI substitution parameters -> params/bi-<n>.parquet.

    Typed headers `name:TYPE`; DATE and DATETIME become naive-UTC timestamps (DATE at
    midnight), exactly as the official Neo4j BI driver converts them.
    """
    import zipfile

    zpath = raw.parent / "ldbc-snb-bi-parameters.zip"
    if not zpath.exists():
        subprocess.run(
            ["curl", "-fsSL", "--retry", "3", "-o", str(zpath), BI_PARAMS_URL], check=True
        )
    prefix = f"ldbc-snb-bi-parameters-sf1-to-sf30000/parameters-sf{w.sf}/"
    with zipfile.ZipFile(zpath) as z:
        for name in sorted(n for n in z.namelist() if n.startswith(prefix) and n.endswith(".csv")):
            lines = z.read(name).decode().splitlines()
            cols = [c.split(":") for c in lines[0].split("|")]
            tmp = raw / "bi-params" / name.rsplit("/", 1)[1]
            tmp.parent.mkdir(exist_ok=True)
            tmp.write_text("\n".join(lines[1:]) + "\n")
            sel = []
            for i, (cname, ctype) in enumerate(cols):
                c = f"column{i:02d}" if len(cols) > 10 else f"column{i}"
                expr = {
                    "ID": f"{c}::BIGINT",
                    "INT": f"{c}::BIGINT",
                    "INT32": f"{c}::BIGINT",
                    "INT64": f"{c}::BIGINT",
                    "STRING": f"{c}::VARCHAR",
                    "DATE": f"{c}::DATE::TIMESTAMP",
                    "DATETIME": f"{c}::TIMESTAMPTZ::TIMESTAMP",
                    "STRING[]": f"string_split({c}, ';')",
                    "ID[]": f"list_transform(string_split({c}, ';'), x -> x::BIGINT)",
                }[ctype]
                sel.append(f"{expr} AS {cname}")
            w.params(
                tmp.stem,
                f"SELECT {', '.join(sel)} FROM read_csv('{tmp}', delim='|', "
                f"header=false, all_varchar=true)",
            )


# ---------------------------------------------------------------- FinBench


def convert_finbench(raw: Path, w: Writer) -> None:
    snap = next(raw.glob("*/snapshot"))
    params = next(raw.glob("*/params"))

    def t(name: str) -> str:
        return _csv(snap / f"{name}.csv", quote="''", escape="''")

    ts = "createTime::TIMESTAMP AS createTime"
    w.node(
        "Account",
        f"SELECT accountId::BIGINT AS id, {ts}, isBlocked::BOOLEAN AS isBlocked, accountType, "
        "nickname, phonenum, email, freqLoginType, lastLoginTime::TIMESTAMP AS lastLoginTime, "
        f"accountLevel FROM {t('Account')}",
    )
    w.node(
        "Company",
        f"SELECT companyId::BIGINT AS id, companyName, isBlocked::BOOLEAN AS isBlocked, {ts}, "
        f"country, city, business, description, url FROM {t('Company')}",
    )
    w.node(
        "Person",
        f"SELECT personId::BIGINT AS id, personName, isBlocked::BOOLEAN AS isBlocked, {ts}, "
        f"gender, birthday::DATE AS birthday, country, city FROM {t('Person')}",
    )
    w.node(
        "Loan",
        f"SELECT loanId::BIGINT AS id, loanAmount::DOUBLE AS loanAmount, balance::DOUBLE AS balance, "
        f"{ts}, loanUsage, interestRate::DOUBLE AS interestRate FROM {t('Loan')}",
    )
    w.node(
        "Medium",
        f"SELECT mediumId::BIGINT AS id, mediumType, isBlocked::BOOLEAN AS isBlocked, {ts}, "
        f"lastLoginTime::TIMESTAMP AS lastLoginTime, riskLevel FROM {t('Medium')}",
    )

    def e(type_: str, src: str, dst: str, sel: str, file: str) -> None:
        w.edge(type_, src, dst, f"SELECT {sel} FROM {t(file)}")

    amt = "amount::DOUBLE AS amount"
    e(
        "TRANSFER",
        "Account",
        "Account",
        f"fromId::BIGINT AS src, toId::BIGINT AS dst, {amt}, {ts}, orderNum::VARCHAR AS orderNum, comment, payType, goodsType",
        "AccountTransferAccount",
    )
    e(
        "WITHDRAW",
        "Account",
        "Account",
        f"fromId::BIGINT AS src, toId::BIGINT AS dst, {amt}, {ts}, comment",
        "AccountWithdrawAccount",
    )
    e(
        "REPAY",
        "Account",
        "Loan",
        f"accountId::BIGINT AS src, loanId::BIGINT AS dst, {amt}, {ts}, comment",
        "AccountRepayLoan",
    )
    e(
        "DEPOSIT",
        "Loan",
        "Account",
        f"loanId::BIGINT AS src, accountId::BIGINT AS dst, {amt}, {ts}, comment",
        "LoanDepositAccount",
    )
    e(
        "SIGN_IN",
        "Medium",
        "Account",
        f"mediumId::BIGINT AS src, accountId::BIGINT AS dst, {ts}, location, comment",
        "MediumSignInAccount",
    )
    for who in ("Person", "Company"):
        key = who.lower() + "Id"
        e(
            "APPLY",
            who,
            "Loan",
            f"{key}::BIGINT AS src, loanId::BIGINT AS dst, loanAmount::DOUBLE AS loanAmount, {ts}, org, comment",
            f"{who}ApplyLoan",
        )
        e(
            "INVEST",
            who,
            "Company",
            f"investorId::BIGINT AS src, companyId::BIGINT AS dst, ratio::DOUBLE AS ratio, {ts}, comment",
            f"{who}InvestCompany",
        )
        e(
            "GUARANTEE",
            who,
            who,
            f"fromId::BIGINT AS src, toId::BIGINT AS dst, {ts}, relation, comment",
            f"{who}Guarantee{who}",
        )
        e(
            "OWN",
            who,
            "Account",
            f"{key}::BIGINT AS src, accountId::BIGINT AS dst, {ts}, comment",
            f"{who}OwnAccount",
        )

    # Official substitution parameters, read positionally (some headers repeat names).
    for f in sorted(params.glob("complex_*_param.csv")):
        w.params(
            f.stem.removesuffix("_param"),
            f"SELECT * FROM read_csv('{f}', delim='|', header=false, skip=1, all_varchar=true)",
        )


def convert_temporal(raw: Path, w: Writer) -> None:
    """Header-less CSVs of the vendored generator (schema of its schema.cypher)."""

    def t(name: str, cols: dict[str, str]) -> str:
        spec = ", ".join(f"'{k}': '{v}'" for k, v in cols.items())
        return f"read_csv('{raw / name}.csv', header=false, delim=',', columns={{{spec}}})"

    ts, amt = "TIMESTAMP", "DECIMAL(18,2)"
    w.node("Account", f"SELECT * FROM {t('account', {'id': 'BIGINT', 'createdAt': ts})}")
    for label in ("Person", "Company", "Merchant"):
        w.node(label, f"SELECT * FROM {t(label.lower(), {'id': 'BIGINT'})}")
    ends = {"src": "BIGINT", "dst": "BIGINT"}
    money = {"ts": ts, "amount": amt}
    w.edge(
        "Transfer",
        "Account",
        "Account",
        f"SELECT * FROM {t('transfer', {**ends, **money, 'currency': 'VARCHAR', 'channel': 'VARCHAR'})}",
    )
    w.edge("Owns", "Person", "Account", f"SELECT * FROM {t('owns_person', ends)}")
    w.edge("Owns", "Company", "Account", f"SELECT * FROM {t('owns_company', ends)}")
    w.edge("SignedIn", "Person", "Account", f"SELECT * FROM {t('signed_in', {**ends, 'ts': ts})}")
    w.edge("Withdraw", "Account", "Merchant", f"SELECT * FROM {t('withdraw', {**ends, **money})}")
    shutil.copy(raw / "planted.json", w.out / "planted.json")


CONVERTERS: dict[str, Callable[[Path, Writer], None]] = {
    "lsqb": convert_lsqb,
    "snb": convert_snb,
    "finbench": convert_finbench,
    "temporal": convert_temporal,
}


def prepare(family: str, sf: str, data_dir: Path, force: bool = False) -> Path:
    out = data_dir / "canonical" / dataset_name(family, sf)
    if (out / "schema.json").exists() and not force:
        print(f"[prepare] {out} exists", flush=True)
        return out
    raw = fetch(family, sf, data_dir)
    if out.exists():
        shutil.rmtree(out)
    w = Writer(family, sf, out)
    CONVERTERS[family](raw, w)
    w.finish()
    return out
