import LeanVerify.Transitions
namespace LeanVerify
def max_born_aiCurvePrice (supply : Nat) : Nat :=
  max_born_aiInitialPrice + max_born_aiSlope * supply
end LeanVerify
