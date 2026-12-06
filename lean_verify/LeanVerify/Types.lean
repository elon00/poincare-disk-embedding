-- Grounded in poincare-disk-embedding (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poincare_disk_embeddingUnitCostWei : Nat := 100000
def poincare_disk_embeddingMaxCap : Nat := 10000
def poincare_disk_embeddingDecimals : Nat := 18
inductive PoincareDiskEmbeddingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
