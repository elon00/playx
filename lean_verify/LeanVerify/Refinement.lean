import LeanVerify.Correctness
namespace LeanVerify
def playxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (playxMint playxInit 2 (2 * playxUnitCostWei)).isSome = true := by decide
example : playxMint { playxInit with locked := 2 } 1 playxUnitCostWei = none := by decide
example : playxAcceptOwner playxInit 0 = none := by decide
end LeanVerify
