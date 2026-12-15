# Deployment — LitVM LiteForge (chain 4441)

## Primary contract (builder-deployed, 2026-12-15)
- Contract: 0x559Be958dCFEf8027E176395033B06bF98a0cc27
- Deploy tx: 0xa33fba9a24f65946ba535f4843507b26d23adb508442b1a4be3c0511da4da53b
  (block 81440773, status ok, value 0)
- Deployer/client: 0xc3C3E494DCC65535feae7027dAC91AE5041333Ef (builder's own wallet,
  signed in his Chrome/Rabby via docs/deploy.html)
- Verified 2026-12-15: explorer creation_status success, creator matches builder
  wallet; RPC eth_getCode 9,641 bytes, sha256
  962571556dbd198c15131c84dd69fde982f75125119c40a886b873958e494833 — identical
  to proof deployment bytecode. Initial state: milestoneCount=0, totalReleased=0,
  balance 0. Builder wallet balance after deploy: ~0.43048 zkLTC.
- Explorer: https://explorer.testnet.liteforge.zeeve.net/address/0x559Be958dCFEf8027E176395033B06bF98a0cc27
- Seed flow: docs/seed.html + SEED-FLOW.md (client signs fund + approve;
  Torque signs contractor/agent/supervisor steps)
- Final verified state 2026-12-15 (RPC, chain 4441): milestoneCount=2;
  milestones 0 and 1 each 0.005 zkLTC, clientApproved=true,
  supervisorApproved=true, status=3 (Released); totalReleased=0.010 zkLTC
  (10000000000000000 wei); contract balance=0.

## Earlier proof deployment
- Contract: 0x5C7428AabE71eEDBCa03A6B50B53AC5B0edC0ead
- Deploy tx: 0xf96cf5caef3c6dbf5beeac1bd119b838f9fd666f5d6a3947425276255d34064b
- Deployer/client: 0x0AC12d16AA0C433f24E9Fb3d1f7818FdAa6802dC (faucet 0.05 zkLTC, tx 0xeb57bc4d470f49a84a01763a2591ef5ffb44ff6c0bde3b239ae594f183a8232f)
- Contractor: 0x001c446100Fe50d680D5b3aA4Ce143bfdc68FD42
- Supervisor: 0xb8FfDeF871F36B68889A9F1cfEcB562085E3ED95
- Agent checker: 0x0E34917DA85875dEe7dBf765aA1f3EF533A4ACF6
- Proof: 3 milestones funded 0.005 zkLTC each, evidence submitted, agent attested,
  client + supervisor approved, released. milestoneCount=3, totalReleased=0.015 zkLTC.
- Release txs: 0x4864932e204c7875e6bd135e7e77a9b65f8ee7d9e52a2f857e1e3a3e4c5c0229,
  0x14e783c9708454b3ea5a66e4a2e3b4b181d51e12aa6897177487c45b74da13bd,
  0x1ac5d5c16130fe3bdd55069067b0294eac927d5ab952017a2efd7a2ba4c6d446
- Explorer: https://explorer.testnet.liteforge.zeeve.net/address/0x5C7428AabE71eEDBCa03A6B50B53AC5B0edC0ead
