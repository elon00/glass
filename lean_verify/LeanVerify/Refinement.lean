import LeanVerify.Correctness
namespace LeanVerify
def glassInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (glassMint glassInit 2 (2 * glassUnitCostWei)).isSome = true := by decide
example : glassMint { glassInit with locked := 2 } 1 glassUnitCostWei = none := by decide
example : glassAcceptOwner glassInit 0 = none := by decide
end LeanVerify
