import std;
import pqc_agile from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let prevs: i64[3] = [0, 1, 3];
    var idx: i64 = 0;
    for mode in 0..4 {
        let valid_m = mode <= 2;
        let min_req = if mode == 0 { 1 } else if mode == 1 { 3 } else { 5 };
        for kem in 0..5 {
            let kl = if kem == 0 { 0 } else if kem == 1 { 1 } else if kem == 2 || kem == 4 { 3 } else { 5 };
            for sig in 0..5 {
                let sl = if sig == 0 { 0 } else if sig == 1 { 1 } else if sig == 2 { 3 } else { 5 };
                let eff = if kl < sl { kl } else { sl };
                let cnsa = kem == 3 && sig == 3;
                for pi in 0..3 {
                    let prev = prevs[pi];
                    let res = pqc_agile::evaluate_suite(mode, kem, sig, prev);
                    let exp = valid_m && eff >= min_req && eff >= prev && (mode != 2 || cnsa);
                    let post = if exp {
                        res.rc == 0 && res.effective_level == eff && res.cnsa2_compliant == cnsa && !res.downgrade_blocked
                    } else if !valid_m {
                        res.rc == 1
                    } else if eff < min_req || eff < prev {
                        res.rc == 3 && res.downgrade_blocked == (eff < prev)
                    } else {
                        res.rc == 4 && !res.cnsa2_compliant
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
