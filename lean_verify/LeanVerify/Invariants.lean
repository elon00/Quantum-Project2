import LeanVerify.Transitions
namespace LeanVerify
def quantum_project2SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_project2MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
