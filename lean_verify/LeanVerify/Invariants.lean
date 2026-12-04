import LeanVerify.Transitions
namespace LeanVerify
def orderxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= orderxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
