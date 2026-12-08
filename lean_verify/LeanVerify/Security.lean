import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_project2_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_project2Mint st amt val = none := by
  simp [quantum_project2Mint, hLock]

theorem quantum_project2_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_project2UnitCostWei) : quantum_project2Mint st amt val = none := by
  unfold quantum_project2Mint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_project2_zero_owner_rejected (st : ContractState) :
    quantum_project2AcceptOwner st 0 = none := by
  simp [quantum_project2AcceptOwner]
end LeanVerify
