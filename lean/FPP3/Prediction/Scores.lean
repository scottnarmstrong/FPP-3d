module

public import FPP3.Prediction.Past
import Mathlib.Tactic.Ring

/-!
# Orthogonality in time and across spatial labels
-/

public section

open MeasureTheory Set Real Filter
open scoped ENNReal

namespace FPP3

variable {τ ζ : Type*} [MeasurableSpace τ] {ν : Measure τ} [IsProbabilityMeasure ν]
    {M : ℕ} {i j : Fin M} {W V : (Fin M → τ) → ℝ} {a b : τ → ℝ}

local notation "P" => Measure.pi (fun _ : Fin M => ν)

theorem prediction_earlier_orthogonal (hij : i < j)
    (hW : PredictionPast i W) (hV : PredictionPast j V)
    (hb : (∫ z, b z ∂ν) = 0)
    (hi : Integrable (fun x => a (x i) * W x * (b (x j) * V x)) P) :
    (∫ x, a (x i) * W x * (b (x j) * V x) ∂P) = 0 := by
  have he (x : Fin M → τ) : a (x i) * W x * (b (x j) * V x) =
      b (x j) * (a (x i) * W x * V x) := by ring
  simp_rw [he] at hi ⊢
  rw [((hW.later_product hij a).mul hV).integral_mul b hi, hb, zero_mul]

theorem prediction_same_product (hW : PredictionPast i W) (hV : PredictionPast i V)
    (hi : Integrable (fun x => a (x i) * W x * (b (x i) * V x)) P) :
    (∫ x, a (x i) * W x * (b (x i) * V x) ∂P) =
      (∫ z, a z * b z ∂ν) * ∫ x, W x * V x ∂P := by
  have he (x : Fin M → τ) : a (x i) * W x * (b (x i) * V x) =
      (a (x i) * b (x i)) * (W x * V x) := by ring
  simp_rw [he] at hi ⊢
  exact (hW.mul hV).integral_mul (fun z => a z * b z) hi

variable {g : ζ → τ → ℝ} {w : Fin M × ζ → (Fin M → τ) → ℝ} {D : ℝ}

theorem prediction_orthogonal (hw : ∀ i, PredictionPast i.1 (w i))
    (ht : ∀ i, MemLp (fun x => g i.2 (x i.1) * w i x) 2 P)
    (h₀ : ∀ k, (∫ z, g k z ∂ν) = 0)
    (ho : ∀ k l, k ≠ l → (∫ z, g k z * g l z ∂ν) = 0)
    (k l : Fin M × ζ) (hne : k ≠ l) :
    (∫ x, g k.2 (x k.1) * w k x * (g l.2 (x l.1) * w l x) ∂P) = 0 := by
  have hi := prediction_integrable_mul (ht k) (ht l)
  rcases k with ⟨i, k⟩
  rcases l with ⟨j, l⟩
  rcases lt_trichotomy i j with hij | hij | hij
  · exact prediction_earlier_orthogonal hij (hw _) (hw _) (h₀ l) hi
  · subst j
    have hkl : k ≠ l := fun he => hne (he ▸ rfl)
    exact (prediction_same_product (hw (i, k)) (hw (i, l)) hi).trans (by rw [ho k l hkl, zero_mul])
  · have hh := prediction_earlier_orthogonal hij (hw (j, l)) (hw (i, k)) (h₀ k)
      (prediction_integrable_mul (ht (j, l)) (ht (i, k)))
    refine (integral_congr_ae (Eventually.of_forall fun x => ?_)).trans hh
    exact mul_comm _ _

theorem prediction_diagonal (hw : ∀ i, PredictionPast i.1 (w i))
    (ht : ∀ i, MemLp (fun x => g i.2 (x i.1) * w i x) 2 P)
    (hd : ∀ k, (∫ z, g k z ^ 2 ∂ν) ≤ D) (i : Fin M × ζ) :
    (∫ x, (g i.2 (x i.1) * w i x) ^ 2 ∂P) ≤ D * ∫ x, w i x ^ 2 ∂P := by
  have he := prediction_same_product (hw i) (hw i) (prediction_integrable_mul (ht i) (ht i))
  simp_rw [← pow_two] at he
  exact he.trans_le (mul_le_mul_of_nonneg_right (hd i.2) (integral_nonneg fun _ => sq_nonneg _))

end FPP3
