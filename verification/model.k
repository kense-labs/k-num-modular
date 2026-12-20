import std;
import num_modular from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let bases: i64[3] = [-2, 0, 3];
    let exps:  i64[4] = [-1, 0, 1, 3];
    let mods:  i64[4] = [0, 1, 5, 7];
    for bi in 3 {
        for ei in 4 {
            for mi in 4 {
                let b = bases[bi];
                let e = exps[ei];
                let m = mods[mi];
                let want = m > 0 && e >= 0;
                var got: i64 = -1;
                let rc = num_modular::mod_pow(b, e, m, got);
                var ok = true;
                if want {
                    var ref_v: i64 = 1 % m;
                    var nb = b % m;
                    if nb < 0 { nb += m; }
                    for i in e { ref_v = (ref_v * nb) % m; }
                    if rc != 0 || got != ref_v || got < 0 || got >= m { ok = false; }
                } else {
                    if rc == 0 || got != 0 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
