namespace pqc_agile_core;

import std;

// KEM IDs: 0=X25519(L0), 1=ML-KEM-512(L1), 2=ML-KEM-768(L3), 3=ML-KEM-1024(L5), 4=X25519MLKEM768(L3,hybrid)
fn kem_level(kem_id: i64) -> i64 {
    if kem_id == 0 { return 0; }
    if kem_id == 1 { return 1; }
    if kem_id == 2 || kem_id == 4 { return 3; }
    if kem_id == 3 { return 5; }
    return -1;
}

fn kem_is_pqc(kem_id: i64) -> bool {
    return kem_id >= 1 && kem_id <= 4;
}

fn kem_is_cnsa2(kem_id: i64) -> bool {
    return kem_id == 3;
}

// SIG IDs: 0=Ed25519(L0), 1=ML-DSA-44(L1), 2=ML-DSA-65(L3), 3=ML-DSA-87(L5), 4=SLH-DSA-256(L5)
fn sig_level(sig_id: i64) -> i64 {
    if sig_id == 0 { return 0; }
    if sig_id == 1 { return 1; }
    if sig_id == 2 { return 3; }
    if sig_id == 3 || sig_id == 4 { return 5; }
    return -1;
}

fn sig_is_pqc(sig_id: i64) -> bool {
    return sig_id >= 1 && sig_id <= 4;
}

fn sig_is_cnsa2(sig_id: i64) -> bool {
    return sig_id == 3;
}

fn min_i64(a: i64, b: i64) -> i64 {
    return if a < b { a } else { b };
}
