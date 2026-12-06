import LeanVerify.Correctness
namespace LeanVerify
def retrieve_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (retrieve_lensMint retrieve_lensInit 2 (2 * retrieve_lensUnitCostWei)).isSome = true := by decide
example : retrieve_lensMint { retrieve_lensInit with locked := 2 } 1 retrieve_lensUnitCostWei = none := by decide
example : retrieve_lensAcceptOwner retrieve_lensInit 0 = none := by decide
end LeanVerify
