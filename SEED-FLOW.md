# Seed milestone flow — primary contract 0x559Be958dCFEf8027E176395033B06bF98a0cc27

Milestone 0: "Termin 1 - Pondasi Klinik Sehat", 0.005 zkLTC.
- Spec checklist text: "TerminLite seed milestone 1 checklist: pondasi selesai; foto bukti terunggah; ukuran sesuai gambar kerja"
  - sha256: 0x72af6dac98bcde02aa9dce3357aa8d99c31a676081bddb49b55e98fa8a557229
- Evidence text: "TerminLite seed milestone 1 evidence: foto pondasi + laporan ukuran 2026-12-15"
  - sha256: 0xc86865a025b155b07878ce840902a581c06da790238c79bce5b334ec80fe5973

## Who signs what

| Step | Function | Signer | Value |
|---|---|---|---|
| 1 | fundMilestone(contractor, supervisor, agentChecker, specHash, title) | **User** 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef (client) via docs/seed.html | 0.005 zkLTC |
| 2 | submitEvidence(0, evidenceHash) | Torque contractor 0x001c446100Fe50d680D5b3aA4Ce143bfdc68FD42 | 0 |
| 3 | agentAttest(0, specHash) | Torque agent checker 0x0E34917DA85875dEe7dBf765aA1f3EF533A4ACF6 | 0 |
| 4 | approve(0) | Torque supervisor 0xb8FfDeF871F36B68889A9F1cfEcB562085E3ED95 | 0 |
| 5 | approve(0) → release 0.005 zkLTC to contractor | **User** (client) via docs/seed.html | 0 |

Torque steps 2–4: `bash seed-torque.sh` (keys in ~/.litvm/*.key, never printed;
role wallets hold ~0.017 / ~0.002 / ~0.002 zkLTC, enough for gas).
Run only after step 1 is confirmed and milestoneCount=1.
