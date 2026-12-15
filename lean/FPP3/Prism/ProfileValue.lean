module

public import FPP3.Prism.FineGradient
public import FPP3.Prism.QuarticMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Correlation tests from an observed cone price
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

noncomputable def profileValue (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) : ℝ :=
  (1/√(p*r))*referencePrice U C p A B f σ Q δ W c u t d (observedCenter U C p A w) x

theorem regional_profileValue (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (B p r Q δ W c u : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (profileValue U C A B p r f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  have he : Measurable (fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) => observedCenter U C p A z.1) :=
    (regional_observedCenter hu hA p).comp measurable_fst
  have hi := regional_referencePrice hf hσ ha hb U C p A B Q δ W c u t d
  exact (hi.comp (he.prodMk measurable_snd)).const_mul _

theorem profileValue_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p r : ℝ) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) (d : CrossingRecord N J)
    (w : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    |profileValue U C A B p r f σ Q δ W c u t d w x| ≤ |1/√(p*r)| * (|-Q*log 4| + |-Q*log δ|) := by
  have hh := referencePrice_bounds hf hσ ha hb U C p A B hQ hδ hδ' W c u t d
    (observedCenter U C p A w) x
  rw [profileValue,abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr
    ⟨by linarith only [hh.1,neg_le_abs (-Q*log 4),abs_nonneg (-Q*log δ)],
     by linarith only [hh.2,le_abs_self (-Q*log δ),abs_nonneg (-Q*log 4)]⟩) (abs_nonneg _)

theorem profileValue_lip (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (h : B ≤ A) (hr : W ≤ 4*r) (hB : t-4*r ≤ B)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (4*stripEnergy f a b c D 1) (profileValue U C A B p r f σ Q δ W c u t d w) := by
  have hh := referencePrice_lipschitz hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp.le h hr hB
    u d (observedCenter U C p A w)
  have he := euclideanLipSq_scale hh (1/√(p*r))
  have hr' : 0 < r := by linarith only [hW,hr]
  have hi : (1/√(p*r))^2*(stripEnergy f a b c D (4*r)*p) = 4*stripEnergy f a b c D 1 := by
    rw [div_pow,sq_sqrt (by positivity),stripEnergy_four]
    field_simp
  rw [hi] at he
  exact he

end FPP3
