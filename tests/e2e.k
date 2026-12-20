import std;
import num_modular from "..";

fn main() {
    var r: i64 = 0;
    // 01: modular exponentiation, negative base, exp=0, mod=1
    assert(num_modular::mod_pow(2, 10, 1000, r) == 0 && r == 24);
    assert(num_modular::mod_pow(-3, 3, 7, r) == 0 && r == 1);
    assert(num_modular::mod_pow(5, 0, 1, r) == 0 && r == 0);

    // 02: negative exponent & non-positive modulus rejected
    let rc_neg = num_modular::mod_pow(2, -1, 7, r);
    assert(rc_neg == 1 && num_modular::modular_diagnostic(rc_neg) == "invalid modulus or negative exponent");
    assert(num_modular::mod_pow(2, 3, 0, r) == 1);

    // 03: modular inverse exists iff coprime
    assert(num_modular::mod_inv(3, 11, r) == 0 && r == 4 && (3 * r) % 11 == 1);
    assert(num_modular::mod_inv(4, 8, r) == 2);

    // 04: non-invertible & ok diagnostics
    assert(num_modular::modular_diagnostic(2) == "modular inverse does not exist");
    assert(num_modular::modular_diagnostic(0) == "ok");
    print("E2E OK");
}
