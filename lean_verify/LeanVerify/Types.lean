-- Grounded in cord (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cordUnitCostWei : Nat := 1
def cordMaxCap : Nat := 10000
def cordDecimals : Nat := 9
inductive CordErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
