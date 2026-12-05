import LeanVerify.Transitions
namespace LeanVerify
def luigi_galvani_aiCurvePrice (supply : Nat) : Nat :=
  luigi_galvani_aiInitialPrice + luigi_galvani_aiSlope * supply
end LeanVerify
