import LeanVerify.Correctness
namespace LeanVerify
def cordInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cordMint cordInit 2 (2 * cordUnitCostWei)).isSome = true := by decide
example : cordMint { cordInit with locked := 2 } 1 cordUnitCostWei = none := by decide
example : cordAcceptOwner cordInit 0 = none := by decide
end LeanVerify
