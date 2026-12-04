-- Grounded in helixx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def helixxUnitCostWei : Nat := 1
def helixxMaxCap : Nat := 10000
def helixxDecimals : Nat := 9
inductive HelixxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
