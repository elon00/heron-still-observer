-- Grounded in heron-still-observer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def heron_still_observerUnitCostWei : Nat := 100000
def heron_still_observerMaxCap : Nat := 10000
def heron_still_observerDecimals : Nat := 18
inductive HeronStillObserverErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
