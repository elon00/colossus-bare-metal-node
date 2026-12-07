import LeanVerify.Transitions
namespace LeanVerify
def colossus_bare_metal_nodeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= colossus_bare_metal_nodeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
