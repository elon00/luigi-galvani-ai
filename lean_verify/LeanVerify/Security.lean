import LeanVerify.Invariants
namespace LeanVerify
theorem luigi_galvani_ai_curve_price_nonzero (supply : Nat) :
    luigi_galvani_aiCurvePrice supply > 0 := by
  unfold luigi_galvani_aiCurvePrice luigi_galvani_aiInitialPrice
  omega

theorem luigi_galvani_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : luigi_galvani_aiDisburse st caller amt = none := by
  simp [luigi_galvani_aiDisburse, hAuth]

theorem luigi_galvani_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : luigi_galvani_aiDisburse st caller amt = none := by
  unfold luigi_galvani_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
