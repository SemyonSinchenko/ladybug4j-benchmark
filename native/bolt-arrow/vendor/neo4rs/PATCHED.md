Vendored neo4rs 0.8.1 (MIT, https://github.com/neo4j-labs/neo4rs), unmodified
except `src/types/integer.rs` `BoltInteger::parse`: tiny-int markers are
sign-extended (`marker as i8 as i64`), so `RETURN -1` decodes as -1, not 255.

Second change (lb4j): `src/version.rs` adds `Version::V4_4`, `Version::V5_0` and
`set_offer_only(Option<&str>)`; with "4.4" or "5.0" the handshake offers only that
version (default: upstream 4.1, 4.0). Used by `BoltClient(..., bolt_version=...)` for
servers without 4.1: Relate (4.4/5.4) and Ladybug4j (5.x). Auth stays in HELLO (valid
up to 5.0); RUN/PULL/RECORD and scalar/list/Date/LocalDateTime values are encoded as
in 4.1. Under 5.0 zoned DateTime (0x49) and node element ids are not decoded; under
4.4 the UTC DateTime patch is never requested.

Tests/examples from the published crate are omitted.
