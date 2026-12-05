import LeanVerify.Invariants
namespace LeanVerify
theorem hans_bethe_ai_curve_price_nonzero (supply : Nat) :
    hans_bethe_aiCurvePrice supply > 0 := by
  unfold hans_bethe_aiCurvePrice hans_bethe_aiInitialPrice
  omega

theorem hans_bethe_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hans_bethe_aiDisburse st caller amt = none := by
  simp [hans_bethe_aiDisburse, hAuth]

theorem hans_bethe_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hans_bethe_aiDisburse st caller amt = none := by
  unfold hans_bethe_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
