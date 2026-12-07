import LeanVerify.State
namespace LeanVerify
def colossus_bare_metal_nodeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * colossus_bare_metal_nodeUnitCostWei then none
  else if st.totalSupply + amount > colossus_bare_metal_nodeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def colossus_bare_metal_nodeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
