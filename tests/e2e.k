import std;
import realtime_stats from "..";

fn main() {
    // 01: low latency clean link -> excellent; high loss -> poor
    let r1 = realtime_stats::report_quality(40, 5, 0);
    assert(r1.ok && r1.r_factor >= 80 && r1.grade == 3);
    let r2 = realtime_stats::report_quality(400, 40, 200);
    assert(r2.ok && r2.r_factor < 50 && r2.grade == 0);

    // 02: diagnostics for negative RTT and loss > 1000 permille
    let e1 = realtime_stats::report_quality(-1, 5, 0);
    assert(!e1.ok && e1.rc == 1 && realtime_stats::stats_diagnostic(e1.rc) == "invalid_quality_metrics");
    let e2 = realtime_stats::report_quality(20, 5, 1001);
    assert(!e2.ok && e2.rc == 1);

    // 03: exact R=80 boundary -> grade 3 (eff_lat=20 -> 93 - 0 - 13 = 80 at loss=52)
    let r3 = realtime_stats::report_quality(20, 0, 52);
    assert(r3.ok && r3.r_factor == 80 && r3.grade == 3);
    // diagnostic coverage
    assert(realtime_stats::stats_diagnostic(0) == "ok");
    assert(realtime_stats::stats_diagnostic(1) == "invalid_quality_metrics");
    assert(realtime_stats::stats_diagnostic(99) == "unknown_stats_error");
    assert(realtime_stats::stats_diagnostic(-1) == "unknown_stats_error");
    // edge coverage
    let r_fair = realtime_stats::report_quality(20, 0, 140);
    assert(r_fair.ok && r_fair.r_factor == 58 && r_fair.grade == 1);
    print("E2E OK");
}
