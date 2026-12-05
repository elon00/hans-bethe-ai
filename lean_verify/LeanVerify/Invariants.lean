import LeanVerify.Transitions
namespace LeanVerify
def hans_bethe_aiCurvePrice (supply : Nat) : Nat :=
  hans_bethe_aiInitialPrice + hans_bethe_aiSlope * supply
end LeanVerify
