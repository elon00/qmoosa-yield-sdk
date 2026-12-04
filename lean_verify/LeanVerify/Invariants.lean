import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_yield_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_yield_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
