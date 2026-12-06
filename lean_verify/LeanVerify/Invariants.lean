import LeanVerify.Transitions
namespace LeanVerify
def torx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
