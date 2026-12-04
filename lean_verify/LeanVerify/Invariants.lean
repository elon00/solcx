import LeanVerify.Transitions
namespace LeanVerify
def solcxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solcxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
