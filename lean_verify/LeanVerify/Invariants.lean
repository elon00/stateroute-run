import LeanVerify.Transitions
namespace LeanVerify
def stateroute_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stateroute_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
