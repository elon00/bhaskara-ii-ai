import LeanVerify.Invariants
namespace LeanVerify
theorem bhaskara_ii_ai_curve_price_nonzero (supply : Nat) :
    bhaskara_ii_aiCurvePrice supply > 0 := by
  unfold bhaskara_ii_aiCurvePrice bhaskara_ii_aiInitialPrice
  omega

theorem bhaskara_ii_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : bhaskara_ii_aiDisburse st caller amt = none := by
  simp [bhaskara_ii_aiDisburse, hAuth]

theorem bhaskara_ii_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : bhaskara_ii_aiDisburse st caller amt = none := by
  unfold bhaskara_ii_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
