import LeanVerify.Transitions
namespace LeanVerify
def poincare_disk_embeddingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poincare_disk_embeddingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
