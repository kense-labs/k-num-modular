namespace num_modular_core;
import std;

inline fn norm_mod(x: i64, m: i64) -> i64 {
    var r = x % m;
    if r < 0 { r += m; }
    return r;
}

inline fn pow_mod_loop(base_in: i64, exp_in: i64, m: i64) -> i64 {
    if m == 1 { return 0; }
    let mu = m as! u64;
    var res: u64 = 1;
    var b:   u64 = norm_mod(base_in, m) as! u64;
    var e = exp_in;
    while e > 0 {
        if (e & 1) == 1 {
            res = (res * b) % mu;
        }
        b = (b * b) % mu;
        e >>= 1;
    }
    return res as! i64;
}

inline fn ext_inv(a: i64, m: i64, inv_out: i64&) -> bool {
    var t:    i64 = 0;
    var newt: i64 = 1;
    var r:    u64 = m as! u64;
    var newr: u64 = norm_mod(a, m) as! u64;
    while newr != 0 {
        let q = r / newr;
        let tmp_t = t - (q as! i64) * newt;
        t = newt;
        newt = tmp_t;
        let tmp_r = r - q * newr;
        r = newr;
        newr = tmp_r;
    }
    if r != 1 { return false; }
    if t < 0 { t += m; }
    inv_out = t;
    return true;
}
