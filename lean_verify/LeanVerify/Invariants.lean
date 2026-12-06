import LeanVerify.Transitions
namespace LeanVerify
def heron_still_observerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heron_still_observerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
