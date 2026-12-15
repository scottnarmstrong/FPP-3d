module

public import FPP3.Prism.RecordDriftProxy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price derivative localized to one set of cells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {η : ℝ} {V : Finset ι}

noncomputable def priceDriftBlock (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s : ℝ) (V : Finset ι)
     (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) : ℝ :=
  ∑ d, ∑ i ∈ V, priceDriftPair μ U C A B p s (recordLikelihood μ (crossingInfo 1 t 12) Y d) f σ Q δ W c u t d i

theorem unitFinePrice_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s R : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ)
    (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) (x : ι → ℝ) :
    |unitFinePrice U C A B p s R f σ Q δ W c u t d z x| ≤ |1/√(R*s)| * (|-Q*log 4| + |-Q*log δ|) := by
  have hh := meanPrice_bounds (normalVector ι)
    (measurable_fresh_slice (measurable_profileResidual hf hσ ha hb U
      (cutRight C p B) W c u t d) (revealNoise U C s A B (fineCenter U C A B p s z) x)) hQ hδ hδ'
  rw [unitFinePrice,abs_mul]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  have he : -Q*log 4 ≤ finePrice U C A B p s f σ Q δ W c u t d z x ∧
      finePrice U C A B p s f σ Q δ W c u t d z x ≤ -Q*log δ := hh
  exact abs_le.mpr
    ⟨by linarith only [he.1,neg_le_abs (-Q*log 4),abs_nonneg (-Q*log δ)],
     by linarith only [he.2,le_abs_self (-Q*log δ),abs_nonneg (-Q*log 4)]⟩

theorem unit_priceDriftBlock (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s : ℝ) (V : Finset ι)
     (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (R : ℝ) :
    (∑ d, ∑ i ∈ V, ∫ z, bridgeLikelihood U C A s (recordLikelihood μ (crossingInfo 1 t 12) Y d) z.1 * bridgeDrift U C A s (recordLikelihood μ (crossingInfo 1 t 12) Y d) z.1 i * normalFirst (unitFinePrice U C A B p s R f σ Q δ W c u t d z) i ∂μ.prod (normalVector ι)) =
      (1/√(R*s))*priceDriftBlock μ Y U C A B p s V f σ Q δ W c u t := by
  unfold priceDriftBlock priceDriftPair unitFinePrice
  simp only [normalFirst_scale,Finset.mul_sum,← integral_const_mul]
  refine Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun i _ =>
    integral_congr_ae (ae_of_all _ fun z => ?_)
  ring

end FPP3
