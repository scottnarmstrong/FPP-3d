module

public import FPP3.Prism.SlopeIntegral
public import FPP3.Prism.WindowDisplacementGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The observed-state gradient comparison on a prescribed window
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
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
  {F : (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ} {v : (WhiteNoiseConfig (Pt 2) × Γ) → ι → ℝ} {E K α θ : ℝ} {S : Set ι}
variable {B : Finset ι} {W : (WhiteNoiseConfig (Pt 2) × Γ) → ι → ℝ} {ε : ℝ}

theorem window_slope_integral [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    {α : ℝ} (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q)
    (t n : ℝ) (j k m : ℕ) (hf : Measurable (Function.uncurry F)) (hw : Measurable W)
    (hF : ∀ z, DisplacementProfile E K m S (windowSchedule C t n j k m) (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) :
    ε/2 * (∫ z, bridgeLikelihood U C A (α*exposureVariance k) q z.1 * slopeError B (F z) (W z) ∂(μ.prod P)) +
      (∑ i, ∫ z, bridgeLikelihood U C A (α*exposureVariance k) q z.1 * W z i * slopeProbe B (F z) (W z) ε i ∂(μ.prod P)) ≤
      (∫ z, terminalLikelihood U C A (α*exposureVariance k) q z.1.1 z.2 * penalizedDisplacement K (F z.1) (slopeProbe B (F z.1) (W z.1) ε) z.2 ∂(μ.prod P).prod (normalVector ι)) +
      (∫ w, weightedExposure (windowInformation U C A α q t n j k m w) ∂μ)/θ := by
  have ht : UnitLikelihood (fun z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) => terminalLikelihood U C A (α*exposureVariance k) q z.1.1 z.2) :=
    ⟨measurable_terminalAux U C A _ hq,fun z => hq.2 _⟩
  have hb : UnitLikelihood (fun z : (WhiteNoiseConfig (Pt 2) × Γ) => bridgeLikelihood U C A (α*exposureVariance k) q z.1) :=
    likelihood_preserving (f := Prod.fst) (q := bridgeLikelihood U C A (α*exposureVariance k) q)
      measurable_fst (bridgeLikelihood_unit U C A _ hq)
  have hi := weighted_window_integrable (μ := μ) U C A α hq t n j k m
  have hd (z : (WhiteNoiseConfig (Pt 2) × Γ)) :
      weightedExposure (projectedEntropy (windowSchedule C t n j k m) (remainingSchedule m)
        (terminalLikelihood U C A (α*exposureVariance k) q z.1)) =
      weightedExposure (windowInformation U C A α q t n j k m z.1) :=
    congrArg weightedExposure (funext (windowSchedule_information hU C A hα hα' hq z.1 t n j k m))
  have hh := integrated_slope_test ht hb (fun _ => rfl) (hi.comp_fst P) hd
    (fun l => windowSchedule_mono C t n j k m (Nat.le_succ l)) hf hw hF hB hW hc
  rw [integral_fun_fst (μ := μ) (ν := P) (fun w => weightedExposure (windowInformation U C A α q t n j k m w)),
    probReal_univ,one_smul] at hh
  exact hh

end FPP3
