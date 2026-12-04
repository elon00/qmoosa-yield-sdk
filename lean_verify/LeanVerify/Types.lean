-- Grounded in qmoosa-yield-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_yield_sdkUnitCostWei : Nat := 100000
def qmoosa_yield_sdkMaxCap : Nat := 10000
def qmoosa_yield_sdkDecimals : Nat := 18
inductive QmoosaYieldSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
