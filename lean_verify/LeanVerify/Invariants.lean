import LeanVerify.Transitions
namespace LeanVerify
def glassSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= glassMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
