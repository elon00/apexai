import LeanVerify.Transitions
namespace LeanVerify
def apexaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= apexaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
