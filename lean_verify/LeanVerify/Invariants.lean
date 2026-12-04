import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_amm_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_amm_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
