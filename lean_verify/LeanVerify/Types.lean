-- Grounded in ductx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ductxUnitCostWei : Nat := 1
def ductxMaxCap : Nat := 10000
def ductxDecimals : Nat := 9
inductive DuctxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
