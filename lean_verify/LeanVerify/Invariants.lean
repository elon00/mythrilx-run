import LeanVerify.Transitions
namespace LeanVerify
def mythrilx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mythrilx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
