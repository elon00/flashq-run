import LeanVerify.Transitions
namespace LeanVerify
def flashq_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashq_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
