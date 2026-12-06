import LeanVerify.Correctness
namespace LeanVerify
def seergate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (seergate_kitMint seergate_kitInit 2 (2 * seergate_kitUnitCostWei)).isSome = true := by decide
example : seergate_kitMint { seergate_kitInit with locked := 2 } 1 seergate_kitUnitCostWei = none := by decide
example : seergate_kitAcceptOwner seergate_kitInit 0 = none := by decide
end LeanVerify
