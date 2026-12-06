import LeanVerify.Correctness
namespace LeanVerify
def poseidon_flow_controlInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poseidon_flow_controlMint poseidon_flow_controlInit 2 (2 * poseidon_flow_controlUnitCostWei)).isSome = true := by decide
example : poseidon_flow_controlMint { poseidon_flow_controlInit with locked := 2 } 1 poseidon_flow_controlUnitCostWei = none := by decide
example : poseidon_flow_controlAcceptOwner poseidon_flow_controlInit 0 = none := by decide
end LeanVerify
