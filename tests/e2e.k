import std;
import math;
import stats_dist from "..";

fn main() {
    let n = stats_dist::probability(0, 0.0, 1.0, 0.0);
    assert(n.ok && abs(n.cdf - 0.5) < 1.0e-7 && n.pdf > 0.39 && n.pdf < 0.40);
    let u = stats_dist::probability(2, 2.0, 6.0, 3.0);
    assert(u.ok && abs(u.pdf - 0.25) < 1.0e-12 && abs(u.cdf - 0.25) < 1.0e-12);

    let bad = stats_dist::probability(0, 0.0, 0.0, 1.0);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_dist::dist_diagnostic(bad.rc) == "invalid distribution parameters");

    let bad_k = stats_dist::probability(9, 0.0, 1.0, 0.0);
    assert(!bad_k.ok && bad_k.rc == 1);
    assert(stats_dist::dist_diagnostic(0) == "ok");
    assert(stats_dist::dist_diagnostic(1) == "unsupported distribution kind");
    let exp_bad = stats_dist::probability(1, 0.0, 0.0, 1.0);
    assert(!exp_bad.ok && exp_bad.rc == 2);
    let exp_neg = stats_dist::probability(1, 2.0, 0.0, -1.0);
    assert(exp_neg.ok && abs(exp_neg.pdf) < 1.0e-12 && abs(exp_neg.cdf) < 1.0e-12);
    let exp_pos = stats_dist::probability(1, 2.0, 0.0, 0.0);
    assert(exp_pos.ok && abs(exp_pos.pdf - 2.0) < 1.0e-12 && abs(exp_pos.cdf) < 1.0e-12);
    print("E2E OK");
}
