import LeanVerify.Correctness
namespace LeanVerify
def plonky_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plonky_kitMint plonky_kitInit 2 (2 * plonky_kitUnitCostWei)).isSome = true := by decide
example : plonky_kitMint { plonky_kitInit with locked := 2 } 1 plonky_kitUnitCostWei = none := by decide
example : plonky_kitAcceptOwner plonky_kitInit 0 = none := by decide
end LeanVerify
