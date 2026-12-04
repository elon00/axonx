-- Grounded in axonx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def axonxUnitCostWei : Nat := 1
def axonxMaxCap : Nat := 10000
def axonxDecimals : Nat := 9
inductive AxonxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
