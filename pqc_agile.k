namespace pqc_agile;

import std;
import .internal.pqc_agile_core;

struct PolicyDecision {
    ok:                bool = false,
    rc:                i64  = 0,
    effective_level:   i64  = 0,
    cnsa2_compliant:   bool = false,
    downgrade_blocked: bool = false,
}

fn agile_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported migration policy mode (0=hybrid, 1=pqc-required, 2=cnsa-2.0)"; }
    if rc == 2 { return "unrecognized KEM or signature algorithm identifier"; }
    if rc == 3 { return "downgrade or insufficient NIST security level blocked by policy"; }
    if rc == 4 { return "CNSA 2.0 compliance requires ML-KEM-1024 and ML-DSA-87"; }
    return "unknown agile policy error";
}

// policy_mode: 0=HYBRID_TRANSITION (min L1), 1=PQC_REQUIRED (min L3), 2=CNSA_2_0 (L5 ML-KEM-1024 + ML-DSA-87)
fn evaluate_suite(policy_mode: i64, kem_id: i64, sig_id: i64, prev_epoch_level: i64) -> PolicyDecision {
    if policy_mode < 0 || policy_mode > 2 {
        return PolicyDecision { ok: false, rc: 1, .. };
    }
    let kl = pqc_agile_core::kem_level(kem_id);
    let sl = pqc_agile_core::sig_level(sig_id);
    if kl < 0 || sl < 0 {
        return PolicyDecision { ok: false, rc: 2, .. };
    }
    let eff_level = pqc_agile_core::min_i64(kl, sl);
    let cnsa_ok = pqc_agile_core::kem_is_cnsa2(kem_id) && pqc_agile_core::sig_is_cnsa2(sig_id);

    let min_req = if policy_mode == 0 { 1 } else if policy_mode == 1 { 3 } else { 5 };
    if eff_level < min_req || eff_level < prev_epoch_level {
        return PolicyDecision {
            ok:                false,
            rc:                3,
            effective_level:   eff_level,
            cnsa2_compliant:   cnsa_ok,
            downgrade_blocked: eff_level < prev_epoch_level,
        };
    }
    if policy_mode == 2 && !cnsa_ok {
        return PolicyDecision {
            ok:                false,
            rc:                4,
            effective_level:   eff_level,
            cnsa2_compliant:   false,
            downgrade_blocked: false,
        };
    }
    return PolicyDecision {
        ok:                true,
        rc:                0,
        effective_level:   eff_level,
        cnsa2_compliant:   cnsa_ok,
        downgrade_blocked: false,
    };
}
