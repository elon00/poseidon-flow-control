import LeanVerify.Invariants
namespace LeanVerify
theorem poseidon_flow_control_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poseidon_flow_controlMint st amt val = none := by
  simp [poseidon_flow_controlMint, hLock]

theorem poseidon_flow_control_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poseidon_flow_controlUnitCostWei) : poseidon_flow_controlMint st amt val = none := by
  unfold poseidon_flow_controlMint
  simp [Nat.not_le_of_lt hUnder]

theorem poseidon_flow_control_zero_owner_rejected (st : ContractState) :
    poseidon_flow_controlAcceptOwner st 0 = none := by
  simp [poseidon_flow_controlAcceptOwner]
end LeanVerify
