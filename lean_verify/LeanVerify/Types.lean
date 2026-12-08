-- Grounded in Quantum-Project2 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, deutsch_jozsa.py)
namespace LeanVerify
def quantum_project2UnitCostWei : Nat := 100000
def quantum_project2MaxCap : Nat := 10000
def quantum_project2Decimals : Nat := 18
inductive QuantumProject2Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
