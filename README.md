# TerminLite — construction milestone escrow on LitVM LiteForge

Small contractors bill per milestone (termin). TerminLite locks zkLTC against a
locked spec checklist hash; the contractor submits an evidence hash; an agent
checker attests the evidence matches the checklist; client + supervisor approve;
funds release. Disputes are resolved by the supervisor.

- Network: LitVM LiteForge testnet, chain ID 4441, gas zkLTC
- RPC: https://rpc.testnet.liteforge.zeeve.net/
- Explorer: https://explorer.testnet.liteforge.zeeve.net/
- Contract: 0x5C7428AabE71eEDBCa03A6B50B53AC5B0edC0ead (see DEPLOYMENT.md)
- Tests: `forge test` — 6/6 passing (full flow, no-attestation gate, checklist
  mismatch, agent-only attestation, dispute refund, double-release impossible)
- Live proof: 3 milestones released, totalReleased 0.015 zkLTC
