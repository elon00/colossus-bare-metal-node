import LeanVerify.Invariants
namespace LeanVerify
theorem colossus_bare_metal_node_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : colossus_bare_metal_nodeMint st amt val = none := by
  simp [colossus_bare_metal_nodeMint, hLock]

theorem colossus_bare_metal_node_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * colossus_bare_metal_nodeUnitCostWei) : colossus_bare_metal_nodeMint st amt val = none := by
  unfold colossus_bare_metal_nodeMint
  simp [Nat.not_le_of_lt hUnder]

theorem colossus_bare_metal_node_zero_owner_rejected (st : ContractState) :
    colossus_bare_metal_nodeAcceptOwner st 0 = none := by
  simp [colossus_bare_metal_nodeAcceptOwner]
end LeanVerify
