import LeanVerify.Invariants
namespace LeanVerify
theorem poincare_disk_embedding_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poincare_disk_embeddingMint st amt val = none := by
  simp [poincare_disk_embeddingMint, hLock]

theorem poincare_disk_embedding_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poincare_disk_embeddingUnitCostWei) : poincare_disk_embeddingMint st amt val = none := by
  unfold poincare_disk_embeddingMint
  simp [Nat.not_le_of_lt hUnder]

theorem poincare_disk_embedding_zero_owner_rejected (st : ContractState) :
    poincare_disk_embeddingAcceptOwner st 0 = none := by
  simp [poincare_disk_embeddingAcceptOwner]
end LeanVerify
