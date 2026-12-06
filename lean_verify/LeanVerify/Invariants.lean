import LeanVerify.Transitions
namespace LeanVerify
def tourney_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tourney_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
