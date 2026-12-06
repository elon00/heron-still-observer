import LeanVerify.Security
namespace LeanVerify
theorem heron_still_observer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : heron_still_observerMint st amt val = some st') :
    st'.totalSupply <= heron_still_observerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold heron_still_observerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem heron_still_observer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : heron_still_observerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold heron_still_observerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
