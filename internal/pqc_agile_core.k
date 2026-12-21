namespace pqc_agile_core;

import std;

let KEM_LVL: i64[8] = [0, 1, 3, 5, 3, -1, -1, -1];
let SIG_LVL: i64[8] = [0, 1, 3, 5, 5, -1, -1, -1];

// KEM IDs: 0=X25519(L0), 1=ML-KEM-512(L1), 2=ML-KEM-768(L3), 3=ML-KEM-1024(L5), 4=X25519MLKEM768(L3,hybrid)
inline fn kem_level(kem_id: i64) -> i64 {
    return if kem_id >= 0 && kem_id <= 4 { KEM_LVL[kem_id & 7] } else { -1 };
}

inline fn kem_is_pqc(kem_id: i64) -> bool {
    return kem_id >= 1 && kem_id <= 4;
}

inline fn kem_is_cnsa2(kem_id: i64) -> bool {
    return kem_id == 3;
}

// SIG IDs: 0=Ed25519(L0), 1=ML-DSA-44(L1), 2=ML-DSA-65(L3), 3=ML-DSA-87(L5), 4=SLH-DSA-256(L5)
inline fn sig_level(sig_id: i64) -> i64 {
    return if sig_id >= 0 && sig_id <= 4 { SIG_LVL[sig_id & 7] } else { -1 };
}

inline fn sig_is_pqc(sig_id: i64) -> bool {
    return sig_id >= 1 && sig_id <= 4;
}

inline fn sig_is_cnsa2(sig_id: i64) -> bool {
    return sig_id == 3;
}

inline fn min_i64(a: i64, b: i64) -> i64 {
    return if a < b { a } else { b };
}
