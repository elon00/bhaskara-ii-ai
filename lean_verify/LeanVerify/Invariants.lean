import LeanVerify.Transitions
namespace LeanVerify
def bhaskara_ii_aiCurvePrice (supply : Nat) : Nat :=
  bhaskara_ii_aiInitialPrice + bhaskara_ii_aiSlope * supply
end LeanVerify
