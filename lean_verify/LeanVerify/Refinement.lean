import LeanVerify.Correctness
namespace LeanVerify
def secgate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secgate_kitMint secgate_kitInit 2 (2 * secgate_kitUnitCostWei)).isSome = true := by decide
example : secgate_kitMint { secgate_kitInit with locked := 2 } 1 secgate_kitUnitCostWei = none := by decide
example : secgate_kitAcceptOwner secgate_kitInit 0 = none := by decide
end LeanVerify
