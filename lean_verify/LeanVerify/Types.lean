-- Grounded in glass (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def glassUnitCostWei : Nat := 1
def glassMaxCap : Nat := 10000
def glassDecimals : Nat := 9
inductive GlassErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
