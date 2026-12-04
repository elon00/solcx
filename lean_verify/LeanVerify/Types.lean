-- Grounded in solcx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solcxUnitCostWei : Nat := 100000
def solcxMaxCap : Nat := 10000
def solcxDecimals : Nat := 18
inductive SolcxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
