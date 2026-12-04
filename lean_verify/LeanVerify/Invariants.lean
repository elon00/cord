import LeanVerify.Transitions
namespace LeanVerify
def cordSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cordMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
