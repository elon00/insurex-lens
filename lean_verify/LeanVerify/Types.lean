-- Grounded in insurex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def insurex_lensUnitCostWei : Nat := 100000
def insurex_lensMaxCap : Nat := 10000
def insurex_lensDecimals : Nat := 18
inductive InsurexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
