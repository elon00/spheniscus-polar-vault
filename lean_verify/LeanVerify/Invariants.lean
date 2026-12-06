import LeanVerify.Transitions
namespace LeanVerify
def spheniscus_polar_vaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spheniscus_polar_vaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
