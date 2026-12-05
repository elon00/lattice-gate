import LeanVerify.Correctness
namespace LeanVerify
def lattice_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lattice_gateMint lattice_gateInit 2 (2 * lattice_gateUnitCostWei)).isSome = true := by decide
example : lattice_gateMint { lattice_gateInit with locked := 2 } 1 lattice_gateUnitCostWei = none := by decide
example : lattice_gateAcceptOwner lattice_gateInit 0 = none := by decide
end LeanVerify
