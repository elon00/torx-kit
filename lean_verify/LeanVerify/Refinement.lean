import LeanVerify.Correctness
namespace LeanVerify
def torx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torx_kitMint torx_kitInit 2 (2 * torx_kitUnitCostWei)).isSome = true := by decide
example : torx_kitMint { torx_kitInit with locked := 2 } 1 torx_kitUnitCostWei = none := by decide
example : torx_kitAcceptOwner torx_kitInit 0 = none := by decide
end LeanVerify
