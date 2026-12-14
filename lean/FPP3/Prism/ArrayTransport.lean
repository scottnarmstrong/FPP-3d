module

public import FPP3.Prism.MismatchSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite transport with a signed cosine defect

The defect retains its sign through both differences and the
summation over rows. The square always uses the reference law and
the cosine always uses the actual law.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

noncomputable def cosineDefect (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (T : ℝ) (J : ℕ) : ℝ :=
  let Z := testDefect J (arraySquares μ f σ a b s n B U Γ sel) (arrayTests μ f σ a b s n B U Γ sel T) 0
  Z 0 - (Z 1 + Z 2)/2

theorem adjacentCost_nonneg {L : ℝ} (hL : 0 ≤ L) : 0 ≤ adjacentCost L := by
  unfold adjacentCost
  positivity

theorem array_transport (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (Γ : ℕ → RectifiableCurve (Pt 2))
    (hsel : Measurable sel) (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n)
    {η : ℝ} (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1)
    {T : ℝ} (hT : 0 < T) :
    let J := lastRow n B η
    arraySquare μ f σ a b s n B U Γ sel 0 1 ≤
      arraySquare μ f σ a b s n B U Γ sel J 1 +
      adjacentCost (stripEnergy f a b (a/(4*b)) D 4) * (3*η) +
      (4*T*(totalRegret μ f σ a b s n B U Γ sel J) + 8*T^2*((J : ℝ)/log n^100)) +
      cosineDefect μ f σ a b s n B U Γ sel T J := by
  intro J
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hC := adjacentCost_nonneg (stripEnergy_nonneg f D ha hb₀.le hc (by norm_num : (0 : ℝ) ≤ 4))
  have hb₁ : 1 ≤ B := by linarith only [hL,log_le_record_scale hn hlog]
  let e := fun j => adjacentCost (stripEnergy f a b (a/(4*b)) D 4) * (rowSize n j/B^1100)
  let Y := arraySquares μ f σ a b s n B U Γ sel
  let Ψ := arrayTests μ f σ a b s n B U Γ sel T
  have hy (j) (hj : j < J) : (Y 1 j + Y 2 j) / 2 - e j ≤ Y 0 (j+1) := by
    unfold Y arraySquares e
    norm_num only [Fin.val_zero,Fin.val_one,Fin.val_two,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat,
      add_zero]
    exact arraySquare_double hf hσ ha hb hD hU hs hsel Γ hn hL hlog hBn hη hη' hj.le
  have he : (∑ j ∈ Finset.range J, e j) ≤ adjacentCost (stripEnergy f a b (a/(4*b)) D 4) * (3*η) := by
    unfold e
    rw [← Finset.mul_sum]
    exact mul_le_mul_of_nonneg_left (rowSize_sum_bound hb₁ hη) hC
  have hm := (abs_le.mp (array_plane_mismatch μ hf hσ.continuous ha hb U s Γ hsel
    hn hL hlog hBn hη hη' hT)).2
  have hg (j) (_ : j < J) : (0 : Fin 3 → ℕ → ℝ) 0 (j+1) ≤
      ((0 : Fin 3 → ℕ → ℝ) 1 j + (0 : Fin 3 → ℕ → ℝ) 2 j) / 2 := by simp
  have hh := signed_row_telescope (Ψ := Ψ) hy hg
  have h₀ (j) : Y 0 j = arraySquare μ f σ a b s n B U Γ sel j 1 := by simp [Y,arraySquares]
  rw [h₀,h₀] at hh
  simp only [Pi.zero_apply] at hh
  change _ ≤ _ + _ + _ + (testDefect J Y Ψ 0 0 -
    (testDefect J Y Ψ 0 1 + testDefect J Y Ψ 0 2)/2)
  change planeMismatch J Ψ ≤ _ at hm
  linarith only [hh,he,hm]

end FPP3
