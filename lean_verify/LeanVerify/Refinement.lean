import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_yield_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_yield_sdkMint qmoosa_yield_sdkInit 2 (2 * qmoosa_yield_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_yield_sdkMint { qmoosa_yield_sdkInit with locked := 2 } 1 qmoosa_yield_sdkUnitCostWei = none := by decide
example : qmoosa_yield_sdkAcceptOwner qmoosa_yield_sdkInit 0 = none := by decide
end LeanVerify
