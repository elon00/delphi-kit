-- Grounded in delphi-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphi_kitUnitCostWei : Nat := 100000
def delphi_kitMaxCap : Nat := 10000
def delphi_kitDecimals : Nat := 18
inductive DelphiKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
