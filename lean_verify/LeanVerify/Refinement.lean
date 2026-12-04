import LeanVerify.Correctness
namespace LeanVerify
def chantxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chantxMint chantxInit 2 (2 * chantxUnitCostWei)).isSome = true := by decide
example : chantxMint { chantxInit with locked := 2 } 1 chantxUnitCostWei = none := by decide
example : chantxAcceptOwner chantxInit 0 = none := by decide
end LeanVerify
