import LeanVerify.Security
namespace LeanVerify
theorem poincare_disk_embedding_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : poincare_disk_embeddingMint st amt val = some st') :
    st'.totalSupply <= poincare_disk_embeddingMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold poincare_disk_embeddingMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem poincare_disk_embedding_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : poincare_disk_embeddingMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold poincare_disk_embeddingMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
