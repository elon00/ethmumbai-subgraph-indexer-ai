-- Grounded in ethmumbai-subgraph-indexer-ai (contracts/EMINDEXProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_subgraph_indexer_aiUnitCostWei : Nat := 100000
def ethmumbai_subgraph_indexer_aiMaxCap : Nat := 10000
def ethmumbai_subgraph_indexer_aiDecimals : Nat := 9
inductive EthmumbaiSubgraphIndexerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
