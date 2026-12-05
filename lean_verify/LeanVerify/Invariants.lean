import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_subgraph_indexer_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_subgraph_indexer_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
