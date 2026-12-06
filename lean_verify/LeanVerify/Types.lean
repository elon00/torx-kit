-- Grounded in torx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def torx_kitUnitCostWei : Nat := 100000
def torx_kitMaxCap : Nat := 10000
def torx_kitDecimals : Nat := 18
inductive TorxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
