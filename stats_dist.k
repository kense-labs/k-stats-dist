namespace stats_dist;

import std;
import math;
import .internal.stats_dist_core;

struct DistEval {
    ok:  bool = false,
    rc:  i64  = 0,
    pdf: f64  = 0.0,
    cdf: f64  = 0.0,
}

inline fn dist_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported distribution kind"; }
    return "invalid distribution parameters";
}

// kind: 0=Normal(mu=p1, sigma=p2>0), 1=Exponential(rate=p1>0), 2=Uniform(a=p1, b=p2>p1)
inline fn probability(kind: i64, p1: f64, p2: f64, x: f64) -> DistEval {
    if kind < 0 || kind > 2 {
        return DistEval { ok: false, rc: 1, .. };
    }
    if kind == 0 {
        if p2 <= 0.0 { return DistEval { ok: false, rc: 2, .. }; }
        let z = (x - p1) / p2;
        let pdf = exp(-0.5 * z * z) / (p2 * sqrt(2.0 * 3.14159265358979323846));
        let cdf = 0.5 * (1.0 + stats_dist_core::erf_fast(z / sqrt(2.0)));
        return DistEval { ok: true, rc: 0, pdf: pdf, cdf: cdf };
    }
    if kind == 1 {
        if p1 <= 0.0 { return DistEval { ok: false, rc: 2, .. }; }
        if x < 0.0 { return DistEval { ok: true, rc: 0, pdf: 0.0, cdf: 0.0 }; }
        return DistEval { ok: true, rc: 0, pdf: p1 * exp(-p1 * x), cdf: 1.0 - exp(-p1 * x) };
    }
    if p2 <= p1 { return DistEval { ok: false, rc: 2, .. }; }
    if x < p1 { return DistEval { ok: true, rc: 0, pdf: 0.0, cdf: 0.0 }; }
    if x > p2 { return DistEval { ok: true, rc: 0, pdf: 0.0, cdf: 1.0 }; }
    return DistEval { ok: true, rc: 0, pdf: 1.0 / (p2 - p1), cdf: (x - p1) / (p2 - p1) };
}
