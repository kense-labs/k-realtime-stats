namespace realtime_stats_core;
import std;

inline fn calc_r_factor(rtt_ms: i64, jitter_ms: i64, loss_permille: i64) -> i64 {
    let eff_lat = rtt_ms / 2 + jitter_ms * 2 + 10;
    var r: i64 = 93;
    if eff_lat > 160 {
        r -= (eff_lat - 160) / 10;
    } else {
        r -= eff_lat / 40;
    }
    r -= (loss_permille * 25) / 100;
    if r < 0 { r = 0; }
    if r > 100 { r = 100; }
    return r;
}
