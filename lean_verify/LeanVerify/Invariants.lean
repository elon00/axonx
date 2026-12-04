import LeanVerify.Transitions
namespace LeanVerify
def axonxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= axonxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
