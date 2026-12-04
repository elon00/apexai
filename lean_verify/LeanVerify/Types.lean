-- Grounded in apexai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def apexaiUnitCostWei : Nat := 1
def apexaiMaxCap : Nat := 10000
def apexaiDecimals : Nat := 9
inductive ApexaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
