-- Grounded in flashq-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashq_runUnitCostWei : Nat := 100000
def flashq_runMaxCap : Nat := 10000
def flashq_runDecimals : Nat := 18
inductive FlashqRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
