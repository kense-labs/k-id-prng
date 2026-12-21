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
    print("E2E OK");
}
