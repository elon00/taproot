-- Grounded in taproot (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taprootUnitCostWei : Nat := 1
def taprootMaxCap : Nat := 10000
def taprootDecimals : Nat := 9
inductive TaprootErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
