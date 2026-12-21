namespace education_version;

import std;
import .internal.education_version_core;

struct VersionRoute {
    ok:          bool = false,
    rc:          i64  = 0,
    matched_idx: i64  = -1,
}

inline fn version_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_version_number"; }
    return "doc_version_not_available";
}

inline fn switch_version(maj: const i64[:], min: const i64[:], active: const bool[:], n: i64, req_maj: i64, req_min: i64) -> VersionRoute {
    if !education_version_core::valid_ver(req_maj, req_min) || n <= 0 || n > maj.len || n > min.len || n > active.len {
        return VersionRoute { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if maj[i] == req_maj && min[i] == req_min && active[i] {
            return VersionRoute { ok: true, rc: 0, matched_idx: i };
        }
    }
    return VersionRoute { ok: false, rc: 2, .. };
}
