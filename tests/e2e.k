import std;
import id_prng from "..";
fn main() {
    var g = id_prng::Generator { .. }; var x: u64 = 99;
    assert(id_prng::prng_diagnostic(id_prng::next_uint(g, x)) == "unseeded" && x == 99);
    assert(id_prng::seed(g, "\x00\x00\x00\x00\x00\x00\x00\x01") == 0);
    assert(id_prng::next_uint(g, x) == 0 && x == 1082269761);
    assert(id_prng::seed(g, "short") == 1 && id_prng::seed(g, "\x00\x00\x00\x00\x00\x00\x00\x00") == 1 && g.state == 1082269761);
    assert(id_prng::below(g, 0, x) == 2 && x == 1082269761);
    var b = id_prng::Generator { state: 1 }; assert(id_prng::next_uint(b, x) == 0);
    for j in 256 { var y: u64 = 0; assert(id_prng::next_uint(g, x) == 0 && id_prng::next_uint(b, y) == 0 && x == y); }
    assert(id_prng::below(g, 1, x) == 0 && x == 0);
    for j in 100 { assert(id_prng::below(g, 17, x) == 0 && x < 17); }
    var big_g = id_prng::Generator { state: 1 };
    assert(id_prng::below(big_g, 10000000000000000000, x) == 0 && x < 10000000000000000000);

    var g2 = id_prng::Generator { .. };
    assert(id_prng::seed_u64(g2, 0) == 1);
    assert(id_prng::seed_u64(g2, 42) == 0);
    var bv: bool = false;
    assert(id_prng::next_bool(g2, bv) == 0);
    var fv: f64 = -1.0;
    assert(id_prng::next_f64(g2, fv) == 0 && fv >= 0.0 && fv < 1.0);
    var rv: i64 = 0;
    assert(id_prng::range(g2, 10, 10, rv) == 2);
    assert(id_prng::range(g2, -5, 15, rv) == 0 && rv >= -5 && rv < 15);
    var buf: u8[19] = [0; 19];
    assert(id_prng::fill_bytes(g2, buf) == 0);
    var arr: i64[8] = [0, 1, 2, 3, 4, 5, 6, 7];
    assert(id_prng::shuffle_i64(g2, arr) == 0);
    var sum: i64 = 0;
    for v in arr { sum += v; }
    assert(sum == 28);

    print("E2E OK");
}
