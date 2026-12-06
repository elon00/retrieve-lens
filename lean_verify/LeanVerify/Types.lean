-- Grounded in retrieve-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retrieve_lensUnitCostWei : Nat := 100000
def retrieve_lensMaxCap : Nat := 10000
def retrieve_lensDecimals : Nat := 18
inductive RetrieveLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
