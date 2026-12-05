import LeanVerify.Correctness
namespace LeanVerify
def delphi_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphi_kitMint delphi_kitInit 2 (2 * delphi_kitUnitCostWei)).isSome = true := by decide
example : delphi_kitMint { delphi_kitInit with locked := 2 } 1 delphi_kitUnitCostWei = none := by decide
example : delphi_kitAcceptOwner delphi_kitInit 0 = none := by decide
end LeanVerify
