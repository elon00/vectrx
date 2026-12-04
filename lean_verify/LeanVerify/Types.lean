-- Grounded in vectrx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vectrxUnitCostWei : Nat := 1
def vectrxMaxCap : Nat := 10000
def vectrxDecimals : Nat := 9
inductive VectrxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
