import LeanVerify.Transitions
namespace LeanVerify
def lattice_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lattice_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
