-- Grounded in chantx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chantxUnitCostWei : Nat := 1
def chantxMaxCap : Nat := 10000
def chantxDecimals : Nat := 9
inductive ChantxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
