module

public import FPP3.Prism.DriftChargeTrip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving the saturation charge to the earlier plane
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {i d : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem sum_planes_back (n : ℝ) (d : ℕ) {F : ℝ → ℝ} (h : ∀ t, 0 ≤ F t ∧ F t ≤ 1) :
    (∑ i ∈ planeIndices n, F (planeStart n+i-d)) ≤
      (∑ i ∈ planeIndices n, F (planeStart n+i)) + d := by
  let G := fun i : ℕ => F (planeStart n+i-d)
  have he (i : ℕ) : G (d+i) = F (planeStart n+i) := by
    unfold G
    rw [show (planeStart n + ((d+i : ℕ) : ℝ)) - d = planeStart n+i by push_cast; ring]
  have hh := sum_shift_bound (f := G) (N := planeCount n) (s := d) (B := 1)
    (fun _ _ => h _)
  simp_rw [he,mul_one] at hh
  exact sub_le_iff_le_add'.mp (by rw [← neg_sub]; exact neg_le_abs _ |>.trans hh)

theorem meanFractionSq_le (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (k : ℕ) (t : ℝ) :
    meanFractionSq μ U l f σ Q δ W c u n Γ sel k t ≤ 1 := by
  have he := measurable_selectedFraction hf hσ ha hb U (boxPoint l) (exposureVariance k)
    Q δ W c u t (D₀ := recordAt f σ n u Γ sel t) (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _)
  have hh (obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
      (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u t (recordAt f σ n u Γ sel t) obs)^2 ≤ 1 := by
    have hu := cutFraction_bounds hf hσ ha hb U (boxPoint l) (exposureVariance k)
      Q hδ hδ' W c u t (recordAt f σ n u Γ sel t obs.1) obs
    exact pow_le_one₀ hu.1 hu.2
  have hi := bounded_integrable_real (P := μ.prod (normalVector (BoxGrid M))) (he.pow_const 2)
    (fun z => by rw [abs_of_nonneg (sq_nonneg _)]; exact hh z)
  exact (integral_range hi (fun z => ⟨sq_nonneg _,hh z⟩)).2

theorem meanFractionSq_shift (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (k : ℕ) (d : ℕ) :
    (∑ i ∈ planeIndices n,
      meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i-d)) ≤
      (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ Q δ W c u n Γ sel k (planeStart n+i)) + d :=
  sum_planes_back n d (fun t => ⟨meanFractionSq_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _ _ _,
    meanFractionSq_le μ hf hσ ha hb hsel U l Q hδ hδ' W c u n Γ k t⟩)

end FPP3
