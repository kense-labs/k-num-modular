namespace num_modular;
import std;
import .internal.num_modular_core;

struct ModMeta {
    modulus: i64 = 1,
}

inline fn modular_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid modulus or negative exponent"; }
    return "modular inverse does not exist";
}

inline fn mod_pow(base: i64, exp: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 0 || modulus > 3037000499 || exp < 0 {
        return 1;
    }
    out = num_modular_core::pow_mod_loop(base, exp, modulus);
    return 0;
}

inline fn mod_inv(a: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 1 || modulus > 3037000499 { return 1; }
    if !num_modular_core::ext_inv(a, modulus, out) { return 2; }
    return 0;
}

inline fn mod_norm(a: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 0 || modulus > 3037000499 { return 1; }
    out = num_modular_core::norm_mod(a, modulus);
    return 0;
}

inline fn mod_add(a: i64, b: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 0 || modulus > 3037000499 { return 1; }
    let na = num_modular_core::norm_mod(a, modulus);
    let nb = num_modular_core::norm_mod(b, modulus);
    var s = na + nb;
    if s >= modulus { s -= modulus; }
    out = s;
    return 0;
}

inline fn mod_sub(a: i64, b: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 0 || modulus > 3037000499 { return 1; }
    let na = num_modular_core::norm_mod(a, modulus);
    let nb = num_modular_core::norm_mod(b, modulus);
    var d = na - nb;
    if d < 0 { d += modulus; }
    out = d;
    return 0;
}

inline fn mod_mul(a: i64, b: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 0 || modulus > 3037000499 { return 1; }
    let na = num_modular_core::norm_mod(a, modulus) as! u64;
    let nb = num_modular_core::norm_mod(b, modulus) as! u64;
    out = ((na * nb) % (modulus as! u64)) as! i64;
    return 0;
}

inline fn mod_div(a: i64, b: i64, modulus: i64, out: i64&) -> i64 {
    out = 0;
    if modulus <= 1 || modulus > 3037000499 { return 1; }
    var inv: i64 = 0;
    if !num_modular_core::ext_inv(b, modulus, inv) { return 2; }
    let na = num_modular_core::norm_mod(a, modulus) as! u64;
    out = ((na * (inv as! u64)) % (modulus as! u64)) as! i64;
    return 0;
}

inline fn crt_pair(a1: i64, m1: i64, a2: i64, m2: i64, out_r: i64&, out_m: i64&) -> i64 {
    out_r = 0;
    out_m = 0;
    if m1 <= 0 || m2 <= 0 || m1 > 3037000499 || m2 > 3037000499 { return 1; }
    var x: i64 = 0;
    var y: i64 = 0;
    let g = num_modular_core::ext_gcd(m1, m2, x, y);
    let r1 = num_modular_core::norm_mod(a1, m1);
    let r2 = num_modular_core::norm_mod(a2, m2);
    let diff = r2 - r1;
    if diff % g != 0 { return 2; }
    let m2g = m2 / g;
    let lcm = (m1 / g) * m2;
    let step = num_modular_core::norm_mod((diff / g) % m2g, m2g) as! u64;
    let xu = num_modular_core::norm_mod(x, m2g) as! u64;
    let k = ((step * xu) % (m2g as! u64)) as! i64;
    out_r = r1 + m1 * k;
    out_m = lcm;
    return 0;
}
