-- Grounded in spheniscus-polar-vault (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spheniscus_polar_vaultUnitCostWei : Nat := 100000
def spheniscus_polar_vaultMaxCap : Nat := 10000
def spheniscus_polar_vaultDecimals : Nat := 18
inductive SpheniscusPolarVaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
