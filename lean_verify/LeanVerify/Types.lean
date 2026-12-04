-- Grounded in qmoosa-amm-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_amm_engineUnitCostWei : Nat := 100000
def qmoosa_amm_engineMaxCap : Nat := 10000
def qmoosa_amm_engineDecimals : Nat := 18
inductive QmoosaAmmEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
