// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// TerminLite: construction milestone (termin) escrow on LitVM LiteForge.
/// A small contractor bills per milestone. The client locks zkLTC against a
/// locked spec checklist hash. The contractor submits an evidence hash; an
/// agent checker attests the evidence matches the checklist; then client and
/// supervisor approve before funds release. No attestation, no release.
contract TerminLite {
    enum Status { Funded, EvidenceSubmitted, Attested, Released, Refunded, Disputed }

    struct Milestone {
        address client;
        address contractor;
        address supervisor;
        address agentChecker;
        uint256 amount;
        bytes32 specChecklistHash;
        bytes32 evidenceHash;
        bool clientApproved;
        bool supervisorApproved;
        Status status;
        string title;
    }

    Milestone[] public milestones;
    mapping(address => uint256) public releasedTo;
    uint256 public totalReleased;

    event MilestoneFunded(uint256 indexed id, address client, address contractor, uint256 amount, bytes32 specChecklistHash);
    event EvidenceSubmitted(uint256 indexed id, bytes32 evidenceHash);
    event AgentAttested(uint256 indexed id, address agentChecker);
    event Approved(uint256 indexed id, address approver);
    event Released(uint256 indexed id, address contractor, uint256 amount);
    event Refunded(uint256 indexed id, address client, uint256 amount);
    event Disputed(uint256 indexed id, address by);

    function fundMilestone(address contractor, address supervisor, address agentChecker, bytes32 specChecklistHash, string calldata title)
        external payable returns (uint256 id)
    {
        require(msg.value > 0, "fund amount zero");
        require(contractor != address(0) && supervisor != address(0) && agentChecker != address(0), "zero party");
        require(specChecklistHash != bytes32(0), "spec hash empty");
        id = milestones.length;
        milestones.push(Milestone(msg.sender, contractor, supervisor, agentChecker, msg.value,
            specChecklistHash, bytes32(0), false, false, Status.Funded, title));
        emit MilestoneFunded(id, msg.sender, contractor, msg.value, specChecklistHash);
    }

    function submitEvidence(uint256 id, bytes32 evidenceHash) external {
        Milestone storage m = milestones[id];
        require(msg.sender == m.contractor, "only contractor");
        require(m.status == Status.Funded, "not funded state");
        require(evidenceHash != bytes32(0), "evidence empty");
        m.evidenceHash = evidenceHash;
        m.status = Status.EvidenceSubmitted;
        emit EvidenceSubmitted(id, evidenceHash);
    }

    /// Agent checker attests evidence matches the locked spec checklist.
    function agentAttest(uint256 id, bytes32 checklistHashSeen) external {
        Milestone storage m = milestones[id];
        require(msg.sender == m.agentChecker, "only agent checker");
        require(m.status == Status.EvidenceSubmitted, "no evidence");
        require(checklistHashSeen == m.specChecklistHash, "checklist mismatch");
        m.status = Status.Attested;
        emit AgentAttested(id, msg.sender);
    }

    function approve(uint256 id) external {
        Milestone storage m = milestones[id];
        require(m.status == Status.Attested, "not attested");
        if (msg.sender == m.client) m.clientApproved = true;
        else if (msg.sender == m.supervisor) m.supervisorApproved = true;
        else revert("not approver");
        emit Approved(id, msg.sender);
        if (m.clientApproved && m.supervisorApproved) _release(id, m);
    }

    function _release(uint256 id, Milestone storage m) internal {
        m.status = Status.Released;
        releasedTo[m.contractor] += m.amount;
        totalReleased += m.amount;
        (bool ok, ) = m.contractor.call{value: m.amount}("");
        require(ok, "transfer failed");
        emit Released(id, m.contractor, m.amount);
    }

    function dispute(uint256 id) external {
        Milestone storage m = milestones[id];
        require(msg.sender == m.client || msg.sender == m.contractor, "not party");
        require(m.status == Status.EvidenceSubmitted || m.status == Status.Attested, "cannot dispute");
        m.status = Status.Disputed;
        emit Disputed(id, msg.sender);
    }

    /// Supervisor resolves a dispute: release to contractor or refund client.
    function resolveDispute(uint256 id, bool payContractor) external {
        Milestone storage m = milestones[id];
        require(msg.sender == m.supervisor, "only supervisor");
        require(m.status == Status.Disputed, "not disputed");
        if (payContractor) { _release(id, m); }
        else {
            m.status = Status.Refunded;
            (bool ok, ) = m.client.call{value: m.amount}("");
            require(ok, "refund failed");
            emit Refunded(id, m.client, m.amount);
        }
    }

    function milestoneCount() external view returns (uint256) { return milestones.length; }
}
