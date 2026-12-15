#!/usr/bin/env bash
# Torque-side seed steps for TerminLite primary contract.
# Run ONLY after user (client) fundMilestone is confirmed (milestoneCount=1).
# Keys stay in ~/.litvm/*.key and are never printed.
set -euo pipefail
export PATH="$HOME/.foundry/bin:$PATH"
RPC="https://rpc.testnet.liteforge.zeeve.net/"
CONTRACT="0x559Be958dCFEf8027E176395033B06bF98a0cc27"
SPEC="0x72af6dac98bcde02aa9dce3357aa8d99c31a676081bddb49b55e98fa8a557229"
EVIDENCE="0xc86865a025b155b07878ce840902a581c06da790238c79bce5b334ec80fe5973"
ID="${1:-0}"

count=$(cast call "$CONTRACT" "milestoneCount()(uint256)" --rpc-url "$RPC")
echo "milestoneCount=$count (seeding id=$ID)"
if [ "$count" -le "$ID" ]; then echo "Milestone $ID belum ter-fund. Stop."; exit 1; fi

echo "1/3 contractor submitEvidence($ID)"
cast send "$CONTRACT" "submitEvidence(uint256,bytes32)" "$ID" "$EVIDENCE" \
  --rpc-url "$RPC" --private-key "$(cat ~/.litvm/contractor.key)"

echo "2/3 agent checker agentAttest($ID)"
cast send "$CONTRACT" "agentAttest(uint256,bytes32)" "$ID" "$SPEC" \
  --rpc-url "$RPC" --private-key "$(cat ~/.litvm/agent.key)"

echo "3/3 supervisor approve($ID)"
cast send "$CONTRACT" "approve(uint256)" "$ID" \
  --rpc-url "$RPC" --private-key "$(cat ~/.litvm/supervisor.key)"

echo "Selesai. Langkah terakhir: user (client) approve($ID) di seed.html untuk release."
