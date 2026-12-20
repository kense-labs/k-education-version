import std;
import education_version from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let mj: const i64[2] = [0, 1];
    let mn: const i64[2] = [8, 0];
    var idx: i64 = 0;
    let ac0s:  const bool[2] = [false, true];
    let rmajs: const i64[4]  = [-1, 0, 1, 2];
    let rmins: const i64[2]  = [0, 8];
    for ai in 0..2 {
        for xi in 0..4 {
            for yi in 0..2 {
                let ac: const bool[2] = [ac0s[ai], true];
                let hit0 = rmajs[xi] == 0 && rmins[yi] == 8 && ac0s[ai];
                let hit1 = rmajs[xi] == 1 && rmins[yi] == 0;
                let exp = rmajs[xi] >= 0 && (hit0 || hit1);
                let r = education_version::switch_version(mj[..], mn[..], ac[..], 2, rmajs[xi], rmins[yi]);
                let post = if exp { r.rc == 0 && r.matched_idx >= 0 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
