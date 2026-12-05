-- Grounded in dvpx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dvpx_runUnitCostWei : Nat := 100000
def dvpx_runMaxCap : Nat := 10000
def dvpx_runDecimals : Nat := 18
inductive DvpxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
