import LeanVerify.Correctness
namespace LeanVerify
def heron_still_observerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heron_still_observerMint heron_still_observerInit 2 (2 * heron_still_observerUnitCostWei)).isSome = true := by decide
example : heron_still_observerMint { heron_still_observerInit with locked := 2 } 1 heron_still_observerUnitCostWei = none := by decide
example : heron_still_observerAcceptOwner heron_still_observerInit 0 = none := by decide
end LeanVerify
