import LeanVerify.Transitions
namespace LeanVerify
def vectrxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vectrxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
