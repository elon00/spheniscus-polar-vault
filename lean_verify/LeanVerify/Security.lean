import LeanVerify.Invariants
namespace LeanVerify
theorem spheniscus_polar_vault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spheniscus_polar_vaultMint st amt val = none := by
  simp [spheniscus_polar_vaultMint, hLock]

theorem spheniscus_polar_vault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spheniscus_polar_vaultUnitCostWei) : spheniscus_polar_vaultMint st amt val = none := by
  unfold spheniscus_polar_vaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem spheniscus_polar_vault_zero_owner_rejected (st : ContractState) :
    spheniscus_polar_vaultAcceptOwner st 0 = none := by
  simp [spheniscus_polar_vaultAcceptOwner]
end LeanVerify
