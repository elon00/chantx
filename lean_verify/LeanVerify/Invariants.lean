import LeanVerify.Transitions
namespace LeanVerify
def chantxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chantxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
