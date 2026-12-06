import LeanVerify.Transitions
namespace LeanVerify
def retrieve_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retrieve_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
