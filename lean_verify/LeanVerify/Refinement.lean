import LeanVerify.Correctness
namespace LeanVerify
def dvpx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dvpx_runMint dvpx_runInit 2 (2 * dvpx_runUnitCostWei)).isSome = true := by decide
example : dvpx_runMint { dvpx_runInit with locked := 2 } 1 dvpx_runUnitCostWei = none := by decide
example : dvpx_runAcceptOwner dvpx_runInit 0 = none := by decide
end LeanVerify
