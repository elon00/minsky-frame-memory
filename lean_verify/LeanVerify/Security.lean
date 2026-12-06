import LeanVerify.Invariants
namespace LeanVerify
theorem minsky_frame_memory_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : minsky_frame_memoryMint st amt val = none := by
  simp [minsky_frame_memoryMint, hLock]

theorem minsky_frame_memory_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * minsky_frame_memoryUnitCostWei) : minsky_frame_memoryMint st amt val = none := by
  unfold minsky_frame_memoryMint
  simp [Nat.not_le_of_lt hUnder]

theorem minsky_frame_memory_zero_owner_rejected (st : ContractState) :
    minsky_frame_memoryAcceptOwner st 0 = none := by
  simp [minsky_frame_memoryAcceptOwner]
end LeanVerify
