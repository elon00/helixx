import LeanVerify.Transitions
namespace LeanVerify
def helixxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= helixxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
