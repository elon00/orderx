import LeanVerify.Correctness
namespace LeanVerify
def orderxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (orderxMint orderxInit 2 (2 * orderxUnitCostWei)).isSome = true := by decide
example : orderxMint { orderxInit with locked := 2 } 1 orderxUnitCostWei = none := by decide
example : orderxAcceptOwner orderxInit 0 = none := by decide
end LeanVerify
