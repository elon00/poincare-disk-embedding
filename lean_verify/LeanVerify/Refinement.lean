import LeanVerify.Correctness
namespace LeanVerify
def poincare_disk_embeddingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poincare_disk_embeddingMint poincare_disk_embeddingInit 2 (2 * poincare_disk_embeddingUnitCostWei)).isSome = true := by decide
example : poincare_disk_embeddingMint { poincare_disk_embeddingInit with locked := 2 } 1 poincare_disk_embeddingUnitCostWei = none := by decide
example : poincare_disk_embeddingAcceptOwner poincare_disk_embeddingInit 0 = none := by decide
end LeanVerify
