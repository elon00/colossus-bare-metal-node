-- Grounded in colossus-bare-metal-node (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def colossus_bare_metal_nodeUnitCostWei : Nat := 100000
def colossus_bare_metal_nodeMaxCap : Nat := 10000
def colossus_bare_metal_nodeDecimals : Nat := 18
inductive ColossusBareMetalNodeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
