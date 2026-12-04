import LeanVerify.Transitions
namespace LeanVerify
def ductxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ductxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
