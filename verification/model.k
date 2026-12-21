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
    // Exercise mod_norm, mod_add, mod_sub, mod_mul, mod_div, crt_pair
    let vals: i64[4] = [-7, 0, 4, 11];
    let pmods: i64[3] = [0, 5, 11];
    for ai in 4 {
        for bi in 4 {
            for mi in 3 {
                let a = vals[ai];
                let b = vals[bi];
                let m = pmods[mi];
                let want = m > 0;
                var out: i64 = 0;
                let rc_a = num_modular::mod_add(a, b, m, out);
                var ok = true;
                if want {
                    var na = a % m; if na < 0 { na += m; }
                    var nb = b % m; if nb < 0 { nb += m; }
                    if rc_a != 0 || out != (na + nb) % m { ok = false; }
                    let rc_s = num_modular::mod_sub(a, b, m, out);
                    if rc_s != 0 || out != (na - nb + m) % m { ok = false; }
                    let rc_m = num_modular::mod_mul(a, b, m, out);
                    if rc_m != 0 || out != (na * nb) % m { ok = false; }
                    let rc_n = num_modular::mod_norm(a, m, out);
                    if rc_n != 0 || out != na { ok = false; }
                    let rc_d = num_modular::mod_div(a, b, m, out);
                    if nb != 0 {
                        if rc_d != 0 || (out * nb) % m != na { ok = false; }
                    } else {
                        if rc_d == 0 { ok = false; }
                    }
                } else {
                    if rc_a == 0 { ok = false; }
                }
                law(k, want, rc_a == 0, ok);
                k += 1;
            }
        }
    }
    var cr: i64 = 0;
    var cm: i64 = 0;
    let rc_c1 = num_modular::crt_pair(2, 3, 3, 5, cr, cm);
    law(k, true, rc_c1 == 0, rc_c1 == 0 && cr == 8 && cm == 15);
    k += 1;
    let rc_c2 = num_modular::crt_pair(1, 4, 2, 6, cr, cm);
    law(k, false, rc_c2 == 0, rc_c2 == 2);
}
