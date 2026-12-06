-- Grounded in minsky-frame-memory (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def minsky_frame_memoryUnitCostWei : Nat := 100000
def minsky_frame_memoryMaxCap : Nat := 10000
def minsky_frame_memoryDecimals : Nat := 18
inductive MinskyFrameMemoryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
