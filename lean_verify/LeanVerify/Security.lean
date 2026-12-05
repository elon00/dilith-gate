import LeanVerify.Invariants
namespace LeanVerify
theorem dilith_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilith_gateMint st amt val = none := by
  simp [dilith_gateMint, hLock]

theorem dilith_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilith_gateUnitCostWei) : dilith_gateMint st amt val = none := by
  unfold dilith_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilith_gate_zero_owner_rejected (st : ContractState) :
    dilith_gateAcceptOwner st 0 = none := by
  simp [dilith_gateAcceptOwner]
end LeanVerify
