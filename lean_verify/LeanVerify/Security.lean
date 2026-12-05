import LeanVerify.Invariants
namespace LeanVerify
theorem lattice_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lattice_gateMint st amt val = none := by
  simp [lattice_gateMint, hLock]

theorem lattice_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lattice_gateUnitCostWei) : lattice_gateMint st amt val = none := by
  unfold lattice_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem lattice_gate_zero_owner_rejected (st : ContractState) :
    lattice_gateAcceptOwner st 0 = none := by
  simp [lattice_gateAcceptOwner]
end LeanVerify
