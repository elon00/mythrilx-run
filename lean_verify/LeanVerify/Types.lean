-- Grounded in mythrilx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mythrilx_runUnitCostWei : Nat := 100000
def mythrilx_runMaxCap : Nat := 10000
def mythrilx_runDecimals : Nat := 18
inductive MythrilxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
