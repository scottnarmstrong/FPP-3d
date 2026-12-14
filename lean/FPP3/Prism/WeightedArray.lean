module

public import FPP3.Prism.WindowInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The weighted array over all crossing symbols
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}

theorem sum_interval_bounds {χ : Type*} (V : Finset χ) {M : ℝ} {D : χ → ℝ}
    (hD : ∀ i ∈ V, 0 ≤ D i ∧ D i ≤ M) :
    0 ≤ (∑ i ∈ V, D i) ∧ (∑ i ∈ V, D i) ≤ V.card*M := by
  refine ⟨Finset.sum_nonneg fun i hi => (hD i hi).1,?_⟩
  simpa only [Finset.sum_const,nsmul_eq_mul] using
    Finset.sum_le_sum (s := V) (fun i hi => (hD i hi).2)

theorem weightedExposure_double_sum {χ β : Type*} {D : χ → β → ℕ → ℝ} {M : ℝ}
    (V : Finset χ) (W : Finset β)
    (hD : ∀ i ∈ V, ∀ j ∈ W, ∀ l, 0 ≤ D i j l ∧ D i j l ≤ M) :
    (∑ i ∈ V, ∑ j ∈ W, weightedExposure (D i j)) =
      weightedExposure (fun l => ∑ i ∈ V, ∑ j ∈ W, D i j l) := by
  have hh (i : χ) (hi : i ∈ V) :
      (∑ j ∈ W, weightedExposure (D i j)) =
        weightedExposure (fun l => ∑ j ∈ W, D i j l) :=
    weightedExposure_sum W (fun j hj => ⟨M,hD i hi j hj⟩)
  rw [Finset.sum_congr rfl hh]
  exact weightedExposure_sum (D := fun i l => ∑ j ∈ W, D i j l) V fun i hi =>
    ⟨_,fun l => sum_interval_bounds W (fun j hj => hD i hi j hj l)⟩

theorem windowInformation_integral_bounds [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (t n : ℝ) (j k m : ℕ) (l : ℕ) :
    0 ≤ (∫ w, windowInformation U C A p q t n j k m w l ∂μ) ∧
      (∫ w, windowInformation U C A p q t n j k m w l ∂μ) ≤ 1 :=
  likelihood_integral_bounds
    ⟨measurable_windowInformation U C A p hq t n j k m l,
      fun w => windowInformation_bounds U C A p hq t n j k m w l⟩

theorem recordWindowInformation_bounds {β : Type*} [Fintype β]
    [IsProbabilityMeasure μ] (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (t n : ℝ) (j k m : ℕ) (l : ℕ) :
    0 ≤ recordWindowInformation μ S Y U C A p t n j k m l ∧
      recordWindowInformation μ S Y U C A p t n j k m l ≤ (Fintype.card β : ℝ) := by
  have hh := sum_interval_bounds (V := Finset.univ) (fun z _ =>
    windowInformation_integral_bounds (μ := μ) U C A p
      (recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) z) t n j k m l)
  rw [Finset.card_univ,mul_one] at hh
  exact hh

theorem recordWindowInformation_integral {β : Type*} [Fintype β]
    [IsProbabilityMeasure μ] (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (t n : ℝ) (j k m : ℕ) :
    (∑ z, ∫ w, weightedExposure (windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w) ∂μ) =
      weightedExposure (recordWindowInformation μ S Y U C A p t n j k m) := by
  have hh (z) (_ : z ∈ (Finset.univ : Finset β)) :
      (∫ w, weightedExposure (windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w) ∂μ) =
        weightedExposure (fun l => ∫ w, windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w l ∂μ) :=
    weighted_window_integral U C A p (recordLikelihood_unit (regionInfo_le S) z) t n j k m
  rw [Finset.sum_congr rfl hh]
  exact weightedExposure_sum (D := fun z l => ∫ w, windowInformation U C A p (recordLikelihood μ (regionInfo S) Y z) t n j k m w l ∂μ)
    Finset.univ fun z _ => ⟨1,windowInformation_integral_bounds U C A p
      (recordLikelihood_unit (regionInfo_le S) z) t n j k m⟩

end FPP3
