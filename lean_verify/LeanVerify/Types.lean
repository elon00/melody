-- Grounded in melody (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def melodyUnitCostWei : Nat := 1
def melodyMaxCap : Nat := 10000
def melodyDecimals : Nat := 9
inductive MelodyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
