import LeanVerify.Correctness
namespace LeanVerify
def insurex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (insurex_lensMint insurex_lensInit 2 (2 * insurex_lensUnitCostWei)).isSome = true := by decide
example : insurex_lensMint { insurex_lensInit with locked := 2 } 1 insurex_lensUnitCostWei = none := by decide
example : insurex_lensAcceptOwner insurex_lensInit 0 = none := by decide
end LeanVerify
