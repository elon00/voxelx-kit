-- Grounded in voxelx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voxelx_kitUnitCostWei : Nat := 100000
def voxelx_kitMaxCap : Nat := 10000
def voxelx_kitDecimals : Nat := 18
inductive VoxelxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
