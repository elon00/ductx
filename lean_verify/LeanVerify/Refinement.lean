import LeanVerify.Correctness
namespace LeanVerify
def ductxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ductxMint ductxInit 2 (2 * ductxUnitCostWei)).isSome = true := by decide
example : ductxMint { ductxInit with locked := 2 } 1 ductxUnitCostWei = none := by decide
example : ductxAcceptOwner ductxInit 0 = none := by decide
end LeanVerify
