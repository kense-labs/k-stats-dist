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
    print("E2E OK");
}
