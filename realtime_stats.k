namespace realtime_stats;
import std;
import .internal.realtime_stats_core;

// Grade: 3=excellent(R>=80), 2=good(R>=65), 1=fair(R>=50), 0=poor(R<50)
struct QualityReport {
    ok:       bool = false,
    rc:       i64  = 0,
    r_factor: i64  = 0,
    grade:    i64  = 0,
}

inline fn stats_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_quality_metrics"; }
    return "unknown_stats_error";
}

inline fn report_quality(rtt_ms: i64, jitter_ms: i64, loss_permille: i64) -> QualityReport {
    if rtt_ms < 0 || jitter_ms < 0 || loss_permille < 0 || loss_permille > 1000 {
        return QualityReport { ok: false, rc: 1, .. };
    }
    let r_val = realtime_stats_core::calc_r_factor(rtt_ms, jitter_ms, loss_permille);
    var g: i64 = 0;
    if r_val >= 80 { g = 3; }
    else if r_val >= 65 { g = 2; }
    else if r_val >= 50 { g = 1; }
    else { g = 0; }
    return QualityReport { ok: true, rc: 0, r_factor: r_val, grade: g };
}
