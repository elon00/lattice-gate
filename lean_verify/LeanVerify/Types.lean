-- Grounded in lattice-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lattice_gateUnitCostWei : Nat := 100000
def lattice_gateMaxCap : Nat := 10000
def lattice_gateDecimals : Nat := 18
inductive LatticeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
