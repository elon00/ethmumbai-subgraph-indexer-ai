import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_subgraph_indexer_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_subgraph_indexer_aiMint ethmumbai_subgraph_indexer_aiInit 2 (2 * ethmumbai_subgraph_indexer_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_subgraph_indexer_aiMint { ethmumbai_subgraph_indexer_aiInit with locked := 2 } 1 ethmumbai_subgraph_indexer_aiUnitCostWei = none := by decide
example : ethmumbai_subgraph_indexer_aiAcceptOwner ethmumbai_subgraph_indexer_aiInit 0 = none := by decide
end LeanVerify
