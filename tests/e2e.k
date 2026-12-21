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

    // 05: mod_norm, mod_add, mod_sub, mod_mul
    assert(num_modular::mod_norm(-13, 5, r) == 0 && r == 2);
    assert(num_modular::mod_norm(5, 0, r) == 1);
    assert(num_modular::mod_add(7, 8, 10, r) == 0 && r == 5);
    assert(num_modular::mod_sub(3, 8, 10, r) == 0 && r == 5);
    assert(num_modular::mod_mul(-4, 6, 7, r) == 0 && r == 4);

    // 06: mod_div
    assert(num_modular::mod_div(6, 3, 11, r) == 0 && r == 2);
    assert(num_modular::mod_div(5, 4, 8, r) == 2);

    // 07: crt_pair
    var cm: i64 = 0;
    assert(num_modular::crt_pair(2, 3, 3, 5, r, cm) == 0 && r == 8 && cm == 15);
    assert(num_modular::crt_pair(1, 4, 2, 6, r, cm) == 2);
    assert(num_modular::crt_pair(1, 4, 3, 6, r, cm) == 0 && r == 9 && cm == 12);
    print("E2E OK");
}
