import LeanVerify.Security
namespace LeanVerify
theorem voxelx_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : voxelx_kitMint st amt val = some st') :
    st'.totalSupply <= voxelx_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold voxelx_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem voxelx_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : voxelx_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold voxelx_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
