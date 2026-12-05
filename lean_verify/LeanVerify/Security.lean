import LeanVerify.Invariants
namespace LeanVerify
theorem mythrilx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mythrilx_runMint st amt val = none := by
  simp [mythrilx_runMint, hLock]

theorem mythrilx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mythrilx_runUnitCostWei) : mythrilx_runMint st amt val = none := by
  unfold mythrilx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem mythrilx_run_zero_owner_rejected (st : ContractState) :
    mythrilx_runAcceptOwner st 0 = none := by
  simp [mythrilx_runAcceptOwner]
end LeanVerify
