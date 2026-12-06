import LeanVerify.Invariants
namespace LeanVerify
theorem tourney_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tourney_kitMint st amt val = none := by
  simp [tourney_kitMint, hLock]

theorem tourney_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tourney_kitUnitCostWei) : tourney_kitMint st amt val = none := by
  unfold tourney_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tourney_kit_zero_owner_rejected (st : ContractState) :
    tourney_kitAcceptOwner st 0 = none := by
  simp [tourney_kitAcceptOwner]
end LeanVerify
