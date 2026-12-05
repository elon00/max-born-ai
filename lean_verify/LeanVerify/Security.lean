import LeanVerify.Invariants
namespace LeanVerify
theorem max_born_ai_curve_price_nonzero (supply : Nat) :
    max_born_aiCurvePrice supply > 0 := by
  unfold max_born_aiCurvePrice max_born_aiInitialPrice
  omega

theorem max_born_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : max_born_aiDisburse st caller amt = none := by
  simp [max_born_aiDisburse, hAuth]

theorem max_born_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : max_born_aiDisburse st caller amt = none := by
  unfold max_born_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
