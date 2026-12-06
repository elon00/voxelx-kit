import LeanVerify.Transitions
namespace LeanVerify
def voxelx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voxelx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
