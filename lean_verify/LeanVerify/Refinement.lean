import LeanVerify.Correctness
namespace LeanVerify
def tourney_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tourney_kitMint tourney_kitInit 2 (2 * tourney_kitUnitCostWei)).isSome = true := by decide
example : tourney_kitMint { tourney_kitInit with locked := 2 } 1 tourney_kitUnitCostWei = none := by decide
example : tourney_kitAcceptOwner tourney_kitInit 0 = none := by decide
end LeanVerify
