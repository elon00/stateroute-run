import LeanVerify.Correctness
namespace LeanVerify
def stateroute_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stateroute_runMint stateroute_runInit 2 (2 * stateroute_runUnitCostWei)).isSome = true := by decide
example : stateroute_runMint { stateroute_runInit with locked := 2 } 1 stateroute_runUnitCostWei = none := by decide
example : stateroute_runAcceptOwner stateroute_runInit 0 = none := by decide
end LeanVerify
