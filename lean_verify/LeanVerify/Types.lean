-- Grounded in seergate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seergate_kitUnitCostWei : Nat := 100000
def seergate_kitMaxCap : Nat := 10000
def seergate_kitDecimals : Nat := 18
inductive SeergateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
