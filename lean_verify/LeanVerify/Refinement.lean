import LeanVerify.Correctness
namespace LeanVerify
def apexaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (apexaiMint apexaiInit 2 (2 * apexaiUnitCostWei)).isSome = true := by decide
example : apexaiMint { apexaiInit with locked := 2 } 1 apexaiUnitCostWei = none := by decide
example : apexaiAcceptOwner apexaiInit 0 = none := by decide
end LeanVerify
