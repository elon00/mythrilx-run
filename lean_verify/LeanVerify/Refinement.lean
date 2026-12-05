import LeanVerify.Correctness
namespace LeanVerify
def mythrilx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mythrilx_runMint mythrilx_runInit 2 (2 * mythrilx_runUnitCostWei)).isSome = true := by decide
example : mythrilx_runMint { mythrilx_runInit with locked := 2 } 1 mythrilx_runUnitCostWei = none := by decide
example : mythrilx_runAcceptOwner mythrilx_runInit 0 = none := by decide
end LeanVerify
