import LeanVerify.Transitions
namespace LeanVerify
def worldxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= worldxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
