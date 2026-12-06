-- Grounded in stateroute-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stateroute_runUnitCostWei : Nat := 100000
def stateroute_runMaxCap : Nat := 10000
def stateroute_runDecimals : Nat := 18
inductive StaterouteRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
