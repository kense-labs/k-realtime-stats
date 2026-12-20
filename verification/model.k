import std;
import realtime_stats from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rtts = [-1, 20, 200];
    let losses = [0, 52, 100, 300, 1001];
    for ri in 3 {
        for li in 5 {
            let r = realtime_stats::report_quality(rtts[ri], 0, losses[li]);
            let exp = rtts[ri] >= 0 && losses[li] <= 1000;
            let want_g = if r.r_factor >= 80 { 3 } else if r.r_factor >= 65 { 2 } else if r.r_factor >= 50 { 1 } else { 0 };
            let post = if exp {
                r.rc == 0 && r.r_factor >= 0 && r.r_factor <= 100 && r.grade == want_g
            } else {
                r.rc == 1 && r.r_factor == 0 && r.grade == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
