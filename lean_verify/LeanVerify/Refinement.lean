import LeanVerify.Correctness
namespace LeanVerify
def worldxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (worldxMint worldxInit 2 (2 * worldxUnitCostWei)).isSome = true := by decide
example : worldxMint { worldxInit with locked := 2 } 1 worldxUnitCostWei = none := by decide
example : worldxAcceptOwner worldxInit 0 = none := by decide
end LeanVerify
