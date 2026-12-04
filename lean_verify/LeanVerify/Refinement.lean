import LeanVerify.Correctness
namespace LeanVerify
def melodyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (melodyMint melodyInit 2 (2 * melodyUnitCostWei)).isSome = true := by decide
example : melodyMint { melodyInit with locked := 2 } 1 melodyUnitCostWei = none := by decide
example : melodyAcceptOwner melodyInit 0 = none := by decide
end LeanVerify
