module

public import FPP3.Prism.FineCenter
public import FPP3.Prism.ShiftCoupling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Terminal displacements under two observation levels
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

noncomputable def finePrice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) : (ι → ℝ) → ℝ :=
  windowPrice U C s A B (cutRight C p B) f σ Q δ W c u t d (fineCenter U C A B p s w)

noncomputable def unitFinePrice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B p s R : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (w : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (x : ι → ℝ) : ℝ :=
  (1/√(R*s))*finePrice U C A B p s f σ Q δ W c u t d w x

theorem cutCenter_sampled (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (B : ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    sampledNoise U C p B (z,0) = cutCenter U C p B z := by
  rw [sampledNoise,refreshNoise_center hU (cut_unit C hp hp' B)]
  simp [cutCenter,noiseShift]

theorem cutCenter_commute (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) {v : ι → ℝ} (hv : ∀ i, Pt.lon (C i) ≤ B → v i = 0)
    (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    cutCenter U C p B (noiseShift U z.1 v,z.2) = noiseShift U (cutCenter U C p B z) v := by
  rw [← cutCenter_sampled hU C hp hp',← cutCenter_sampled hU C hp hp' B z]
  exact sampledNoise_commute hU hp hp' hv (z,0)

theorem finePrice_actual (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 < p) (hp' : p ≤ 1) (hB : B ≤ A) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ)))) :
    finePrice U C A B p s f σ Q δ W c u t d (liftedState U C A s z) (liftedInnovation U C A s z) =
      cutPrediction U C p B f σ Q δ W c u t d (coarseObservation U C A p s z) := by
  rw [finePrice,windowPrice,fineCenter_reveal hU C hp hp' hB,cutPrediction_eq,
    conePrediction_profile hU (cut_unit C hp.le hp' B)]
  rfl

theorem finePrice_translated (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 < p) (hp' : p ≤ 1) (hB : B ≤ A) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ))))
    {v : ι → ℝ}
    (hv : ∀ i, v i ≠ 0 → B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A) :
    finePrice U C A B p s f σ Q δ W c u t d (liftedState U C A s z) (liftedInnovation U C A s z+v) =
      cutPrediction U C p B f σ Q δ W c u t d (noiseShift U (coarseObservation U C A p s z).1 (√s • v),(coarseObservation U C A p s z).2) := by
  have he (i : ι) (hi : Pt.lon (C i) ≤ B) : (√s • v) i = 0 := by
    have hh : v i = 0 := by_contra fun h => (hv i h).1.not_ge hi
    simp [hh]
  rw [finePrice,windowPrice,revealNoise_shift_supported U C A B s _ _ hv,
    fineCenter_reveal hU C hp hp' hB,
    ← cutCenter_commute hU C hp.le hp' he,cutPrediction_eq,
    conePrediction_profile hU (cut_unit C hp.le hp' B)]
  rfl

theorem unitFinePrice_difference (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 < p) (hp' : p ≤ 1) (hB : B ≤ A) (s R : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × (ι → ℝ))))
    {v : ι → ℝ}
    (hv : ∀ i, v i ≠ 0 → B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A) :
    forwardDifference (unitFinePrice U C A B p s R f σ Q δ W c u t d (liftedState U C A s z)) v (liftedInnovation U C A s z) =
      (cutPrediction U C p B f σ Q δ W c u t d (noiseShift U (coarseObservation U C A p s z).1 (√s • v),(coarseObservation U C A p s z).2) -
        cutPrediction U C p B f σ Q δ W c u t d (coarseObservation U C A p s z)) / √(R*s) := by
  rw [forwardDifference,unitFinePrice,unitFinePrice,
    finePrice_translated hU C hp hp' hB s f σ Q δ W c u t d z hv,
    finePrice_actual hU C hp hp' hB]
  ring

end FPP3
