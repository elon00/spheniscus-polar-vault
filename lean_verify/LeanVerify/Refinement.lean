import LeanVerify.Correctness
namespace LeanVerify
def spheniscus_polar_vaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spheniscus_polar_vaultMint spheniscus_polar_vaultInit 2 (2 * spheniscus_polar_vaultUnitCostWei)).isSome = true := by decide
example : spheniscus_polar_vaultMint { spheniscus_polar_vaultInit with locked := 2 } 1 spheniscus_polar_vaultUnitCostWei = none := by decide
example : spheniscus_polar_vaultAcceptOwner spheniscus_polar_vaultInit 0 = none := by decide
end LeanVerify
