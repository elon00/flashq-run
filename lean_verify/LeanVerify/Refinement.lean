import LeanVerify.Correctness
namespace LeanVerify
def flashq_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flashq_runMint flashq_runInit 2 (2 * flashq_runUnitCostWei)).isSome = true := by decide
example : flashq_runMint { flashq_runInit with locked := 2 } 1 flashq_runUnitCostWei = none := by decide
example : flashq_runAcceptOwner flashq_runInit 0 = none := by decide
end LeanVerify
