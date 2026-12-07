import LeanVerify.Correctness
namespace LeanVerify
def colossus_bare_metal_nodeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (colossus_bare_metal_nodeMint colossus_bare_metal_nodeInit 2 (2 * colossus_bare_metal_nodeUnitCostWei)).isSome = true := by decide
example : colossus_bare_metal_nodeMint { colossus_bare_metal_nodeInit with locked := 2 } 1 colossus_bare_metal_nodeUnitCostWei = none := by decide
example : colossus_bare_metal_nodeAcceptOwner colossus_bare_metal_nodeInit 0 = none := by decide
end LeanVerify
