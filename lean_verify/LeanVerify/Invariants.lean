import LeanVerify.Transitions
namespace LeanVerify
def bohrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bohrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
