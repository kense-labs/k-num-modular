namespace num_modular_core;
import std;

inline fn norm_mod(x: i64, m: i64) -> i64 {
    var r = x % m;
    if r < 0 { r += m; }
    return r;
}

inline fn pow_mod_loop(base_in: i64, exp_in: i64, m: i64) -> i64 {
    if m == 1 { return 0; }
    if exp_in == 0 { return 1; }
    let mu = m as! u64;
    var res: u64 = 1;
    var b:   u64 = norm_mod(base_in, m) as! u64;
    var e = exp_in;
    while e > 1 {
        if (e & 1) == 1 {
            res = (res * b) % mu;
        }
        b = (b * b) % mu;
        e >>= 1;
    }
    return ((res * b) % mu) as! i64;
}

inline fn ext_gcd(a_in: i64, b_in: i64, x_out: i64&, y_out: i64&) -> i64 {
    var old_r = a_in;
    var r = b_in;
    var old_s: i64 = 1;
    var s: i64 = 0;
    var old_t: i64 = 0;
    var t: i64 = 1;
    while r != 0 {
        let q = old_r / r;
        let nr = old_r - q * r;
        old_r = r;
        r = nr;
        let ns = old_s - q * s;
        old_s = s;
        s = ns;
        let nt = old_t - q * t;
        old_t = t;
        t = nt;
    }
    x_out = old_s;
    y_out = old_t;
    return old_r;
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
