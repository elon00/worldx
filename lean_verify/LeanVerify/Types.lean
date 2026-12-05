-- Grounded in worldx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def worldxUnitCostWei : Nat := 1
def worldxMaxCap : Nat := 10000
def worldxDecimals : Nat := 9
inductive WorldxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
