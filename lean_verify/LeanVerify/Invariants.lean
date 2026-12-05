import LeanVerify.Transitions
namespace LeanVerify
def dilith_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilith_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
