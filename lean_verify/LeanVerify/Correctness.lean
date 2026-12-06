import LeanVerify.Security
namespace LeanVerify
theorem spheniscus_polar_vault_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spheniscus_polar_vaultMint st amt val = some st') :
    st'.totalSupply <= spheniscus_polar_vaultMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spheniscus_polar_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spheniscus_polar_vault_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spheniscus_polar_vaultMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spheniscus_polar_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
