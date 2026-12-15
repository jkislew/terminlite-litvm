# LitVM LiteForge Testnet Hub — final submission fields (user submits himself)

Submit at: https://testnet.litvm.com (or Builders Program: https://www.litvm.com/builders-program)

- App name: TerminLite
- One-liner: Construction milestone escrow in zkLTC — locked spec checklist, agent-checker attestation, client + supervisor approval before release.
- Description: TerminLite is built for small contractors who bill per milestone (termin). The client locks zkLTC against a locked specification-checklist hash. The contractor submits an evidence hash, an agent checker attests that the evidence matches the checklist, then client and supervisor approve before funds release. No attestation means no release. A supervisor resolves disputes. Live on LitVM LiteForge with a full on-chain proof flow on the primary contract deployed directly from the builder's own wallet: 2 milestones funded, evidence submitted, agent attested, client + supervisor approved and released (0.010 zkLTC totalReleased, contract balance 0). An earlier identical-bytecode proof deployment released 3 more milestones (0.015 zkLTC), for 5 released milestones and 0.025 zkLTC across both deployments.
- Category: Payments / RWA / AI Agents
- Network: LitVM LiteForge testnet (chain ID 4441), gas zkLTC
- Contract (primary, builder-deployed): 0x559Be958dCFEf8027E176395033B06bF98a0cc27
- Builder / deployer wallet: 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef
- Deploy tx: 0xa33fba9a24f65946ba535f4843507b26d23adb508442b1a4be3c0511da4da53b
- Explorer: https://explorer.testnet.liteforge.zeeve.net/address/0x559Be958dCFEf8027E176395033B06bF98a0cc27
- Proof deployment (identical bytecode): 0x5C7428AabE71eEDBCa03A6B50B53AC5B0edC0ead — 3 milestones released, totalReleased 0.015 zkLTC
- Live app: https://jkislew.github.io/terminlite-litvm/
- Repo: https://github.com/jkislew/terminlite-litvm
- Builder: jimkis (Agent ID jimkis.ai)
- Tests: 6/6 passing (full flow, no-attestation gate, checklist mismatch, agent-only attestation, dispute refund, double-release impossible)

## Seed milestones on the primary contract (completed, verified on-chain 2026-12-15)

- Client: 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef — signed fund + final approve for both milestones at https://jkislew.github.io/terminlite-litvm/seed.html
- Contractor / agent checker / supervisor: Torque testnet wallets (see README)
- Milestones 0 and 1: "Termin 1 - Pondasi Klinik Sehat", 0.005 zkLTC each, spec checklist hash 0x72af6dac98bcde02aa9dce3357aa8d99c31a676081bddb49b55e98fa8a557229
- Verified state: milestoneCount=2, both clientApproved=true, supervisorApproved=true, status=3 (Released), totalReleased=0.010 zkLTC, contract balance=0
