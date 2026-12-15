# TerminLite — construction milestone escrow on LitVM LiteForge

Small contractors bill per milestone (termin). TerminLite locks zkLTC against a
locked spec checklist hash; the contractor submits an evidence hash; an agent
checker attests the evidence matches the checklist; client + supervisor approve;
funds release. Disputes are resolved by the supervisor.

- Network: LitVM LiteForge testnet, chain ID 4441, gas zkLTC
- RPC: https://rpc.testnet.liteforge.zeeve.net/
- Explorer: https://explorer.testnet.liteforge.zeeve.net/
- **Primary contract: 0x559Be958dCFEf8027E176395033B06bF98a0cc27**
  - Deployed by builder wallet 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef
  - Deploy tx: 0xa33fba9a24f65946ba535f4843507b26d23adb508442b1a4be3c0511da4da53b
  - Explorer: https://explorer.testnet.liteforge.zeeve.net/address/0x559Be958dCFEf8027E176395033B06bF98a0cc27
  - Proof on primary contract (verified 2026-12-15): milestoneCount=2, both
    milestones clientApproved=true, supervisorApproved=true, status=Released,
    totalReleased=0.010 zkLTC, contract balance=0
- Live app: https://jkislew.github.io/terminlite-litvm/
- Seed milestone (client signs fund + approve): https://jkislew.github.io/terminlite-litvm/seed.html
- Tests: `forge test` — 6/6 passing (full flow, no-attestation gate, checklist
  mismatch, agent-only attestation, dispute refund, double-release impossible)
- Earlier proof deployment: 0x5C7428AabE71eEDBCa03A6B50B53AC5B0edC0ead —
  identical bytecode, 3 milestones released, totalReleased 0.015 zkLTC
  (see DEPLOYMENT.md and proof-txs.txt)

## Roles in the seed flow

- Client: 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef (builder wallet; signs
  `fundMilestone` 0.005 zkLTC and final `approve`)
- Contractor: 0x001c446100Fe50d680D5b3aA4Ce143bfdc68FD42 (`submitEvidence`)
- Agent checker: 0x0E34917DA85875dEe7dBf765aA1f3EF533A4ACF6 (`agentAttest`)
- Supervisor: 0xb8FfDeF871F36B68889A9F1cfEcB562085E3ED95 (`approve`, dispute resolution)
