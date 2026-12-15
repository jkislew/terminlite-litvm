// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "../src/TerminLite.sol";

contract TerminLiteTest {
    TerminLite t;
    address client = address(0xC1);
    address contractor = address(0xC2);
    address supervisor = address(0xC3);
    address agent = address(0xA6);
    bytes32 spec = keccak256("checklist: foundation 40x40, rebar D13, concrete K250");

    function setUp() public { t = new TerminLite(); vm.deal(client, 10 ether); }
    // minimal cheatcode interface
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);

    function _fund() internal returns (uint256 id) {
        vm.prank(client);
        id = t.fundMilestone{value: 1 ether}(contractor, supervisor, agent, spec, "Termin 1 pondasi");
    }
    function testFullFlowReleases() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("photo+invoice evidence"));
        vm.prank(agent); t.agentAttest(id, spec);
        vm.prank(client); t.approve(id);
        uint256 before = contractor.balance;
        vm.prank(supervisor); t.approve(id);
        require(contractor.balance == before + 1 ether, "not paid");
        require(t.totalReleased() == 1 ether, "total");
    }
    function testNoAttestationNoRelease() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("ev"));
        vm.prank(client);
        try t.approve(id) { revert("should fail"); } catch {}
    }
    function testChecklistMismatchReverts() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("ev"));
        vm.prank(agent);
        try t.agentAttest(id, keccak256("wrong checklist")) { revert("should fail"); } catch {}
    }
    function testOnlyAgentAttests() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("ev"));
        vm.prank(client);
        try t.agentAttest(id, spec) { revert("should fail"); } catch {}
    }
    function testDisputeRefund() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("ev"));
        vm.prank(client); t.dispute(id);
        uint256 before = client.balance;
        vm.prank(supervisor); t.resolveDispute(id, false);
        require(client.balance == before + 1 ether, "not refunded");
    }
    function testDoubleReleaseImpossible() public {
        uint256 id = _fund();
        vm.prank(contractor); t.submitEvidence(id, keccak256("ev"));
        vm.prank(agent); t.agentAttest(id, spec);
        vm.prank(client); t.approve(id);
        vm.prank(supervisor); t.approve(id);
        vm.prank(client);
        try t.approve(id) { revert("should fail"); } catch {}
    }
}
interface Vm {
    function deal(address, uint256) external;
    function prank(address) external;
}
