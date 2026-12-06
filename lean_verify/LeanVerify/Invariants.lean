import LeanVerify.Transitions
namespace LeanVerify
def minsky_frame_memorySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= minsky_frame_memoryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
