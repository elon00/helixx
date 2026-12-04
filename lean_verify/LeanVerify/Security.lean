import LeanVerify.Invariants
namespace LeanVerify
theorem helixx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : helixxMint st amt val = none := by
  simp [helixxMint, hLock]

theorem helixx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * helixxUnitCostWei) : helixxMint st amt val = none := by
  unfold helixxMint
  simp [Nat.not_le_of_lt hUnder]

theorem helixx_zero_owner_rejected (st : ContractState) :
    helixxAcceptOwner st 0 = none := by
  simp [helixxAcceptOwner]
end LeanVerify
