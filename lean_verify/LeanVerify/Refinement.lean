import LeanVerify.Correctness
namespace LeanVerify
def voxelx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voxelx_kitMint voxelx_kitInit 2 (2 * voxelx_kitUnitCostWei)).isSome = true := by decide
example : voxelx_kitMint { voxelx_kitInit with locked := 2 } 1 voxelx_kitUnitCostWei = none := by decide
example : voxelx_kitAcceptOwner voxelx_kitInit 0 = none := by decide
end LeanVerify
