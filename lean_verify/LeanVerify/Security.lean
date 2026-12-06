import LeanVerify.Invariants
namespace LeanVerify
theorem heron_still_observer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heron_still_observerMint st amt val = none := by
  simp [heron_still_observerMint, hLock]

theorem heron_still_observer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heron_still_observerUnitCostWei) : heron_still_observerMint st amt val = none := by
  unfold heron_still_observerMint
  simp [Nat.not_le_of_lt hUnder]

theorem heron_still_observer_zero_owner_rejected (st : ContractState) :
    heron_still_observerAcceptOwner st 0 = none := by
  simp [heron_still_observerAcceptOwner]
end LeanVerify
