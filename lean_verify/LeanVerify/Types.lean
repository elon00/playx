-- Grounded in playx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def playxUnitCostWei : Nat := 1
def playxMaxCap : Nat := 10000
def playxDecimals : Nat := 9
inductive PlayxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
