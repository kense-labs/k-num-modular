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
