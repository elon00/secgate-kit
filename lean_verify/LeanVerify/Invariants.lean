import LeanVerify.Transitions
namespace LeanVerify
def secgate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= secgate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
