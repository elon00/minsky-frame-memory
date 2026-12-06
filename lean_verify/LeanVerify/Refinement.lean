import LeanVerify.Correctness
namespace LeanVerify
def minsky_frame_memoryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (minsky_frame_memoryMint minsky_frame_memoryInit 2 (2 * minsky_frame_memoryUnitCostWei)).isSome = true := by decide
example : minsky_frame_memoryMint { minsky_frame_memoryInit with locked := 2 } 1 minsky_frame_memoryUnitCostWei = none := by decide
example : minsky_frame_memoryAcceptOwner minsky_frame_memoryInit 0 = none := by decide
end LeanVerify
