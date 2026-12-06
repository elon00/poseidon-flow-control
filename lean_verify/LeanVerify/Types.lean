-- Grounded in poseidon-flow-control (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poseidon_flow_controlUnitCostWei : Nat := 100000
def poseidon_flow_controlMaxCap : Nat := 10000
def poseidon_flow_controlDecimals : Nat := 18
inductive PoseidonFlowControlErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
