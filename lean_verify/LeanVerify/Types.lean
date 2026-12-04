-- Grounded in bohr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bohrUnitCostWei : Nat := 1
def bohrMaxCap : Nat := 10000
def bohrDecimals : Nat := 9
inductive BohrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
