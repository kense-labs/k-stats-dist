import std;
import math;
import stats_dist from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in 0..4 {
        for p_ok in 0..2 {
            for xi in 0..3 {
                let x = (xi * 1.0) - 0.5;
                let p1 = if kind == 1 { if p_ok == 1 { 2.0 } else { 0.0 } } else { 0.0 };
                let p2 = if p_ok == 1 { 2.0 } else { 0.0 };
                let res = stats_dist::probability(kind, p1, p2, x);
                let exp = kind >= 0 && kind <= 2 && p_ok == 1;
                let post = if exp {
                    res.rc == 0 && res.pdf >= 0.0 && res.cdf >= -1.0e-9 && res.cdf <= 1.0 + 1.0e-9
                } else {
                    res.rc > 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
