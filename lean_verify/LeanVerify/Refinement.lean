import LeanVerify.Correctness
namespace LeanVerify
def vectrxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vectrxMint vectrxInit 2 (2 * vectrxUnitCostWei)).isSome = true := by decide
example : vectrxMint { vectrxInit with locked := 2 } 1 vectrxUnitCostWei = none := by decide
example : vectrxAcceptOwner vectrxInit 0 = none := by decide
end LeanVerify
