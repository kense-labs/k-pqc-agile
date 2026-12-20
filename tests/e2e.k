import std;
import pqc_agile from "..";

fn main() {
    // 01. Valid CNSA 2.0 (ML-KEM-1024 + ML-DSA-87) and PQC-required L3 (X25519MLKEM768 + ML-DSA-65)
    let cnsa = pqc_agile::evaluate_suite(2, 3, 3, 3);
    assert(cnsa.ok && cnsa.rc == 0 && cnsa.effective_level == 5 && cnsa.cnsa2_compliant && !cnsa.downgrade_blocked);

    let l3 = pqc_agile::evaluate_suite(1, 4, 2, 1);
    assert(l3.ok && l3.effective_level == 3 && !l3.cnsa2_compliant);

    // 02. Anti-downgrade blocks L1 suite after L3 epoch; CNSA 2.0 rejects SLH-DSA-256 when ML-DSA-87 required
    let dg = pqc_agile::evaluate_suite(0, 1, 1, 3);
    assert(!dg.ok && dg.rc == 3 && dg.downgrade_blocked);
    assert(pqc_agile::agile_diagnostic(dg.rc) == "downgrade or insufficient NIST security level blocked by policy");

    let non_cnsa = pqc_agile::evaluate_suite(2, 3, 4, 0);
    assert(!non_cnsa.ok && non_cnsa.rc == 4 && !non_cnsa.cnsa2_compliant);
    assert(pqc_agile::agile_diagnostic(non_cnsa.rc) == "CNSA 2.0 compliance requires ML-KEM-1024 and ML-DSA-87");

    // 03. Invalid policy mode and classical downgrade rejected
    let bad_p = pqc_agile::evaluate_suite(9, 3, 3, 0);
    assert(!bad_p.ok && bad_p.rc == 1);
    let cls = pqc_agile::evaluate_suite(0, 0, 2, 0);
    assert(!cls.ok && cls.rc == 3);
    assert(pqc_agile::evaluate_suite(0, 99, 1, 0).rc == 2);
    assert(pqc_agile::evaluate_suite(0, 1, 99, 0).rc == 2);
    assert(pqc_agile::agile_diagnostic(99) == "unknown agile policy error");
    print("E2E OK");
}
