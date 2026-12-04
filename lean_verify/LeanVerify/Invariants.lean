import LeanVerify.Transitions
namespace LeanVerify
def playxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= playxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
