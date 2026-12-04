import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_yield_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_yield_sdkMint st amt val = none := by
  simp [qmoosa_yield_sdkMint, hLock]

theorem qmoosa_yield_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_yield_sdkUnitCostWei) : qmoosa_yield_sdkMint st amt val = none := by
  unfold qmoosa_yield_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_yield_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_yield_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_yield_sdkAcceptOwner]
end LeanVerify
