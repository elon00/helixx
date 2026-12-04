import LeanVerify.Correctness
namespace LeanVerify
def helixxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (helixxMint helixxInit 2 (2 * helixxUnitCostWei)).isSome = true := by decide
example : helixxMint { helixxInit with locked := 2 } 1 helixxUnitCostWei = none := by decide
example : helixxAcceptOwner helixxInit 0 = none := by decide
end LeanVerify
