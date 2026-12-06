import LeanVerify.Invariants
namespace LeanVerify
theorem stateroute_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stateroute_runMint st amt val = none := by
  simp [stateroute_runMint, hLock]

theorem stateroute_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stateroute_runUnitCostWei) : stateroute_runMint st amt val = none := by
  unfold stateroute_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem stateroute_run_zero_owner_rejected (st : ContractState) :
    stateroute_runAcceptOwner st 0 = none := by
  simp [stateroute_runAcceptOwner]
end LeanVerify
