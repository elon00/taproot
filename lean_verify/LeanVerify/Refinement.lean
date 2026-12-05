import LeanVerify.Correctness
namespace LeanVerify
def taprootInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taprootMint taprootInit 2 (2 * taprootUnitCostWei)).isSome = true := by decide
example : taprootMint { taprootInit with locked := 2 } 1 taprootUnitCostWei = none := by decide
example : taprootAcceptOwner taprootInit 0 = none := by decide
end LeanVerify
