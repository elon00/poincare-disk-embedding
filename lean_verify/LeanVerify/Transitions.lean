import LeanVerify.State
namespace LeanVerify
def poincare_disk_embeddingMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * poincare_disk_embeddingUnitCostWei then none
  else if st.totalSupply + amount > poincare_disk_embeddingMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def poincare_disk_embeddingAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
