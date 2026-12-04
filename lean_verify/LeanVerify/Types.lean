-- Grounded in orderx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def orderxUnitCostWei : Nat := 1
def orderxMaxCap : Nat := 10000
def orderxDecimals : Nat := 9
inductive OrderxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
