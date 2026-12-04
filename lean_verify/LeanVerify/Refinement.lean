import LeanVerify.Correctness
namespace LeanVerify
def bohrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bohrMint bohrInit 2 (2 * bohrUnitCostWei)).isSome = true := by decide
example : bohrMint { bohrInit with locked := 2 } 1 bohrUnitCostWei = none := by decide
example : bohrAcceptOwner bohrInit 0 = none := by decide
end LeanVerify
