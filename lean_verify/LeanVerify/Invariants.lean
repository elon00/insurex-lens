import LeanVerify.Transitions
namespace LeanVerify
def insurex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= insurex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
