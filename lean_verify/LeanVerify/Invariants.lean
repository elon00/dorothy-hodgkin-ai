import LeanVerify.Transitions
namespace LeanVerify
def dorothy_hodgkin_aiCurvePrice (supply : Nat) : Nat :=
  dorothy_hodgkin_aiInitialPrice + dorothy_hodgkin_aiSlope * supply
end LeanVerify
