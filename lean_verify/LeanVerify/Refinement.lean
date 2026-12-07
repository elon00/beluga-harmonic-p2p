import LeanVerify.Correctness
namespace LeanVerify
def beluga_harmonic_p2pInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (beluga_harmonic_p2pMint beluga_harmonic_p2pInit 2 (2 * beluga_harmonic_p2pUnitCostWei)).isSome = true := by decide
example : beluga_harmonic_p2pMint { beluga_harmonic_p2pInit with locked := 2 } 1 beluga_harmonic_p2pUnitCostWei = none := by decide
example : beluga_harmonic_p2pAcceptOwner beluga_harmonic_p2pInit 0 = none := by decide
end LeanVerify
