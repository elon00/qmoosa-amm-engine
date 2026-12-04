import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_amm_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_amm_engineMint st amt val = none := by
  simp [qmoosa_amm_engineMint, hLock]

theorem qmoosa_amm_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_amm_engineUnitCostWei) : qmoosa_amm_engineMint st amt val = none := by
  unfold qmoosa_amm_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_amm_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_amm_engineAcceptOwner st 0 = none := by
  simp [qmoosa_amm_engineAcceptOwner]
end LeanVerify
