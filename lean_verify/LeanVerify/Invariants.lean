import LeanVerify.Transitions
namespace LeanVerify
def seergate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seergate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
