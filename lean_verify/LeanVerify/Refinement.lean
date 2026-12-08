import LeanVerify.Correctness
namespace LeanVerify
def quantum_project2Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_project2Mint quantum_project2Init 2 (2 * quantum_project2UnitCostWei)).isSome = true := by decide
example : quantum_project2Mint { quantum_project2Init with locked := 2 } 1 quantum_project2UnitCostWei = none := by decide
example : quantum_project2AcceptOwner quantum_project2Init 0 = none := by decide
end LeanVerify
