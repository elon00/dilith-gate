-- Grounded in dilith-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dilith_gateUnitCostWei : Nat := 100000
def dilith_gateMaxCap : Nat := 10000
def dilith_gateDecimals : Nat := 18
inductive DilithGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
