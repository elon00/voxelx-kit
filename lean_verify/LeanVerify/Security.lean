import LeanVerify.Invariants
namespace LeanVerify
theorem voxelx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voxelx_kitMint st amt val = none := by
  simp [voxelx_kitMint, hLock]

theorem voxelx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voxelx_kitUnitCostWei) : voxelx_kitMint st amt val = none := by
  unfold voxelx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem voxelx_kit_zero_owner_rejected (st : ContractState) :
    voxelx_kitAcceptOwner st 0 = none := by
  simp [voxelx_kitAcceptOwner]
end LeanVerify
