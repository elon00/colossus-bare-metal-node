import LeanVerify.Security
namespace LeanVerify
theorem colossus_bare_metal_node_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : colossus_bare_metal_nodeMint st amt val = some st') :
    st'.totalSupply <= colossus_bare_metal_nodeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold colossus_bare_metal_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem colossus_bare_metal_node_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : colossus_bare_metal_nodeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold colossus_bare_metal_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
