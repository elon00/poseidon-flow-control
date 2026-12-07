import LeanVerify.Transitions
namespace LeanVerify
def poseidon_flow_controlSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poseidon_flow_controlMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
