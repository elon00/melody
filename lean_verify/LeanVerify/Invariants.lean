import LeanVerify.Transitions
namespace LeanVerify
def melodySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= melodyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
