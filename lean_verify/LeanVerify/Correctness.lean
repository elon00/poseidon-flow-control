import LeanVerify.Security
namespace LeanVerify
theorem poseidon_flow_control_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : poseidon_flow_controlMint st amt val = some st') :
    st'.totalSupply <= poseidon_flow_controlMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold poseidon_flow_controlMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem poseidon_flow_control_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : poseidon_flow_controlMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold poseidon_flow_controlMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
