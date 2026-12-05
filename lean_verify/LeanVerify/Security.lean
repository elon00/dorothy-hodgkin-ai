import LeanVerify.Invariants
namespace LeanVerify
theorem dorothy_hodgkin_ai_curve_price_nonzero (supply : Nat) :
    dorothy_hodgkin_aiCurvePrice supply > 0 := by
  unfold dorothy_hodgkin_aiCurvePrice dorothy_hodgkin_aiInitialPrice
  omega

theorem dorothy_hodgkin_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : dorothy_hodgkin_aiDisburse st caller amt = none := by
  simp [dorothy_hodgkin_aiDisburse, hAuth]

theorem dorothy_hodgkin_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : dorothy_hodgkin_aiDisburse st caller amt = none := by
  unfold dorothy_hodgkin_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
