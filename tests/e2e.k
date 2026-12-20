import std;
import education_version from "..";

fn main() {
    let mj: const i64[2]  = [0, 1];
    let mn: const i64[2]  = [8, 0];
    let ac: const bool[2] = [false, true];
    let r = education_version::switch_version(mj[..], mn[..], ac[..], 2, 1, 0);
    assert(r.ok && r.matched_idx == 1);

    let off = education_version::switch_version(mj[..], mn[..], ac[..], 2, 0, 8);
    assert(!off.ok && off.rc == 2);
    assert(education_version::version_diagnostic(off.rc) == "doc_version_not_available");

    let e1 = education_version::switch_version(mj[..], mn[..], ac[..], 2, -1, 0);
    assert(!e1.ok && e1.rc == 1);
    assert(education_version::version_diagnostic(0) == "ok");
    assert(education_version::version_diagnostic(1) == "negative_version_number");
    print("E2E OK");
}
