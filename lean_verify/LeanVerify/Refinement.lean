import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_amm_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_amm_engineMint qmoosa_amm_engineInit 2 (2 * qmoosa_amm_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_amm_engineMint { qmoosa_amm_engineInit with locked := 2 } 1 qmoosa_amm_engineUnitCostWei = none := by decide
example : qmoosa_amm_engineAcceptOwner qmoosa_amm_engineInit 0 = none := by decide
end LeanVerify
