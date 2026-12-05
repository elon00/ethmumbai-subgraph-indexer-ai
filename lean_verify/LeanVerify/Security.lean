import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_subgraph_indexer_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_subgraph_indexer_aiMint st amt val = none := by
  simp [ethmumbai_subgraph_indexer_aiMint, hLock]

theorem ethmumbai_subgraph_indexer_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_subgraph_indexer_aiUnitCostWei) : ethmumbai_subgraph_indexer_aiMint st amt val = none := by
  unfold ethmumbai_subgraph_indexer_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_subgraph_indexer_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_subgraph_indexer_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_subgraph_indexer_aiAcceptOwner]
end LeanVerify
