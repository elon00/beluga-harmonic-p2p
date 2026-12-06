import LeanVerify.Transitions
namespace LeanVerify
def beluga_harmonic_p2pSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= beluga_harmonic_p2pMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
