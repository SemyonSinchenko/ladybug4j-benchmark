use crate::errors::{Error, Result};
use bytes::{BufMut, Bytes, BytesMut};
use std::cmp::PartialEq;
use std::fmt::Debug;
use std::sync::atomic::{AtomicU32, Ordering};

/// lb4j patch: the Bolt version the handshake offers exclusively, as (minor << 8) | major;
/// 0 = upstream behaviour (offer 4.1, 4.0). Process-wide.
static OFFER_ONLY: AtomicU32 = AtomicU32::new(0);

/// lb4j patch: offer only `version` ("4.4" or "5.0") to later connections in this process,
/// or the upstream default (4.1, 4.0) for `None`. For servers without 4.1 (Relate: 4.4/5.4,
/// Ladybug4j: 5.x).
pub fn set_offer_only(version: Option<&str>) -> Result<()> {
    let v = match version {
        None => 0,
        Some("4.4") => 0x0404,
        Some("5.0") => 0x0005,
        Some(other) => {
            return Err(Error::UnsupportedVersion(format!(
                "cannot offer Bolt {other}; supported: 4.4, 5.0 (default: 4.1/4.0)"
            )))
        }
    };
    OFFER_ONLY.store(v, Ordering::SeqCst);
    Ok(())
}

#[derive(Debug, PartialEq, Eq, Clone, Copy, PartialOrd, Ord)]
pub enum Version {
    V4,
    V4_1,
    /// lb4j patch: Bolt 4.4. Same messages as 4.1 for this client (HELLO with auth, RUN with
    /// db, PULL n/qid); the UTC DateTime patch is never negotiated, so values decode as 4.1.
    V4_4,
    /// lb4j patch: Bolt 5.0 (auth still in HELLO). RUN/PULL/RECORD and the scalar, list,
    /// Date and LocalDateTime structures are unchanged from 4.x; DateTime with zone (0x49)
    /// and element ids of nodes are not decoded -- fine for scalar/list results.
    V5_0,
}

impl Version {
    pub fn supported_versions() -> Bytes {
        let mut bytes = BytesMut::with_capacity(16);
        let versions: [u32; 4] = match OFFER_ONLY.load(Ordering::SeqCst) {
            0 => [0x0104, 0x0004, 0, 0],
            v => [v, 0, 0, 0],
        };
        for version in versions.iter() {
            bytes.put_u32(*version);
        }
        bytes.freeze()
    }

    pub fn parse(version_bytes: [u8; 4]) -> Result<Version> {
        match u32::from_be_bytes(version_bytes) {
            5 => Ok(Version::V5_0),
            0x0404 => Ok(Version::V4_4),
            260 => Ok(Version::V4_1),
            4 => Ok(Version::V4),
            v => Err(Error::UnsupportedVersion(format!(
                "version {} is not supported",
                v
            ))),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn should_parse_version() {
        assert_eq!(Version::parse([0, 0, 1, 4]).unwrap(), Version::V4_1);
        assert_eq!(Version::parse([0, 0, 0, 4]).unwrap(), Version::V4);
    }
}
