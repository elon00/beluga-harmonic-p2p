-- Grounded in beluga-harmonic-p2p (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def beluga_harmonic_p2pUnitCostWei : Nat := 100000
def beluga_harmonic_p2pMaxCap : Nat := 10000
def beluga_harmonic_p2pDecimals : Nat := 18
inductive BelugaHarmonicP2PErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
