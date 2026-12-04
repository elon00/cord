import LeanVerify.Invariants
namespace LeanVerify
theorem cord_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cordMint st amt val = none := by
  simp [cordMint, hLock]

theorem cord_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cordUnitCostWei) : cordMint st amt val = none := by
  unfold cordMint
  simp [Nat.not_le_of_lt hUnder]

theorem cord_zero_owner_rejected (st : ContractState) :
    cordAcceptOwner st 0 = none := by
  simp [cordAcceptOwner]
end LeanVerify
