import LeanVerify.Invariants
namespace LeanVerify
theorem flashq_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashq_runMint st amt val = none := by
  simp [flashq_runMint, hLock]

theorem flashq_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashq_runUnitCostWei) : flashq_runMint st amt val = none := by
  unfold flashq_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashq_run_zero_owner_rejected (st : ContractState) :
    flashq_runAcceptOwner st 0 = none := by
  simp [flashq_runAcceptOwner]
end LeanVerify
