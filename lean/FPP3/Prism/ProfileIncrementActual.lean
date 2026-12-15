module

public import FPP3.Prism.EntryCosineGap
public import FPP3.Prism.ChangeExpectations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Identifying actual and fresh profile increments
-/

public section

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
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem profileIncrement_fresh (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (v h : ℝ) (r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    profileIncrement U C p v h r f σ Q δ W c u t d
      (bridgeNoise U C (t+10) p z.1 z.2) =
      freshChange U C p (t+10) (t-v) (t-h) (√(p*r)) f σ Q δ W c u t d z := by
  rw [profileIncrement_reference,freshChange,cutCenter_observed hU C hp hp']
  rfl

theorem profileIncrement_actual (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hv : 0 ≤ v) (hh : v ≤ h) (r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    profileIncrement U C p v h r f σ Q δ W c u t d
      (bridgeNoise U C (t+10) p z.1 z.2) (cutInnovation U C p (t+10) z) =
      actualChange U C p (t-v) (t-h) (√(p*r)) f σ Q δ W c u t d z := by
  rw [profileIncrement_fresh hU C hp hp',freshChange,actualChange,
    cutChange_reference hU C hp hp' (sub_le_sub_left hh t)
      (by linarith only [hv] : t-v ≤ t+10)]

theorem profileCosine_actual (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hv : 0 ≤ v) (hh : v ≤ h)
    {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
    (hd : ∀ i, MeasurableSet {w | Y w = i})
    (hm : ∀ d : CrossingRecord N J, Measurable (Function.uncurry (profileIncrement U C p v h r f σ Q δ W c u t d)))
    (τ : ℝ) :
    (∫ z, exposureTest U C (t+10) p
      (fun w y => cosineTest τ (profileIncrement U C p v h r f σ Q δ W c u t (Y z.1) w y)) z
        ∂μ.prod (normalVector ι)) =
      actualChangeMean μ (cosineTest τ) U C p (t-v) (t-h) (√(p*r)) f σ Q δ W c u t Y -
      freshChangeMean μ (cosineTest τ) U C p (t+10) (t-v) (t-h) (√(p*r)) f σ Q δ W c u t Y := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have he := selected_test_integral (F := fun (d : CrossingRecord N J) w y =>
    cosineTest τ (profileIncrement U C p v h r f σ Q δ W c u t d w y))
    hμ hU hd C (t+10) hp hp' (fun d => integrable_cosineTest (hm d).aemeasurable τ)
  simp_rw [profileIncrement_actual hU C hp hp' hv hh,profileIncrement_fresh hU C hp hp'] at he
  exact he

end FPP3
