import LeanVerify.Correctness
namespace LeanVerify
def axonxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (axonxMint axonxInit 2 (2 * axonxUnitCostWei)).isSome = true := by decide
example : axonxMint { axonxInit with locked := 2 } 1 axonxUnitCostWei = none := by decide
example : axonxAcceptOwner axonxInit 0 = none := by decide
end LeanVerify
