import LeanVerify.Invariants
namespace LeanVerify
theorem dvpx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dvpx_runMint st amt val = none := by
  simp [dvpx_runMint, hLock]

theorem dvpx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dvpx_runUnitCostWei) : dvpx_runMint st amt val = none := by
  unfold dvpx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem dvpx_run_zero_owner_rejected (st : ContractState) :
    dvpx_runAcceptOwner st 0 = none := by
  simp [dvpx_runAcceptOwner]
end LeanVerify
