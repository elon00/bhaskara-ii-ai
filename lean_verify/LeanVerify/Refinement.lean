import LeanVerify.Correctness
namespace LeanVerify
def bhaskara_ii_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (bhaskara_ii_aiDisburse bhaskara_ii_aiInitReserve 7 200).isSome = true := by decide
example : bhaskara_ii_aiDisburse bhaskara_ii_aiInitReserve 9 200 = none := by decide
example : bhaskara_ii_aiDisburse bhaskara_ii_aiInitReserve 7 600 = none := by decide
end LeanVerify
