namespace id_prng;
import std;
// Deterministic xorshift64 for reproducible simulation only.
struct Generator { state: u64 = 0 }
inline fn prng_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "need an eight-byte seed with a nonzero value"; } if rc == 2 { return "empty range"; } return "unseeded"; }
inline fn seed(g: Generator&, bytes: const u8[:]) -> i64 {
    if bytes.len != 8 { return 1; } var x: u64 = 0; for byte in bytes { x = (x << 8) | byte; }
    if x == 0 { return 1; } g.state = x; return 0;
}
inline fn next_uint(g: Generator&, out: u64&) -> i64 {
    if g.state == 0 { return 3; }
    var x = g.state; x ^= x << 13; x ^= x >> 7; x ^= x << 17; g.state = x; out = x; return 0;
}
// Discard the short prefix of the nonzero 64-bit range before reduction.
inline fn below(g: Generator&, bound: u64, out: u64&) -> i64 {
    if bound == 0 { return 2; }
    var x: u64 = 0;
    let rc0 = next_uint(g, x);
    if rc0 != 0 { return rc0; }
    if x < bound {
        let maxval: u64 = 18446744073709551615;
        let reject = maxval % bound;
        while x <= reject { let rc = next_uint(g, x); if rc != 0 { return rc; } }
    }
    out = x % bound;
    return 0;
}
