import LeanVerify.Correctness
namespace LeanVerify
def solcxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solcxMint solcxInit 2 (2 * solcxUnitCostWei)).isSome = true := by decide
example : solcxMint { solcxInit with locked := 2 } 1 solcxUnitCostWei = none := by decide
example : solcxAcceptOwner solcxInit 0 = none := by decide
end LeanVerify
