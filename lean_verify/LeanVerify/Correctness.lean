import LeanVerify.Security
namespace LeanVerify
theorem minsky_frame_memory_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : minsky_frame_memoryMint st amt val = some st') :
    st'.totalSupply <= minsky_frame_memoryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold minsky_frame_memoryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem minsky_frame_memory_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : minsky_frame_memoryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold minsky_frame_memoryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
