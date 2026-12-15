module

public import FPP3.Prism.ProfileIncrement
public import FPP3.Prism.DriftSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial support of both parts of the fresh increment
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

theorem profileValue_depends (hh : 0 ≤ h) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    DependsOn (profileValue U C (t+10) (t-h) p r f σ Q δ W c u t d w) (↑(ageStrip C t (-10) h) : Set ι) := by
  have he := windowPrice_dependsOn (U := U) (show t-h ≤ t+10 by linarith only [hh])
    (C := C) (S := (↑(ageStrip C t (-10) h) : Set ι))
    (fun i hl hu => mem_ageStrip.mpr ⟨by linarith only [hu],by linarith only [hl]⟩)
    p (cutRight C p (t-h)) f σ Q δ W c u t d (observedCenter U C p (t+10) w)
  exact fun _ _ hxy => congrArg (fun z => 1/√(p*r)*z) (he hxy)

theorem profileIncrement_depends (hv : 0 ≤ v) (hv' : v ≤ h) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    DependsOn (profileIncrement U C p v h r f σ Q δ W c u t d w) (↑(ageStrip C t (-10) h) : Set ι) := by
  have hs : (↑(ageStrip C t (-10) v) : Set ι) ⊆ (↑(ageStrip C t (-10) h) : Set ι) := by
    intro i hi
    have hh := mem_ageStrip.mp hi
    exact mem_ageStrip.mpr ⟨hh.1,hh.2.trans_le hv'⟩
  intro x y he
  rw [profileIncrement,profileIncrement,
    profileValue_depends (hv.trans hv') U C p r f σ Q δ W c u t d w he,
    (profileValue_depends hv U C p r f σ Q δ W c u t d w).mono hs he]

theorem profileRemainder_depends (hv : 0 ≤ v) (hv' : v ≤ h) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    DependsOn (profileRemainder U C p v h r f σ Q δ W c u t d w) (↑(ageStrip C t (-10) h) : Set ι) := by
  refine blockRemainder_depends ?_ (profileIncrement_depends hv hv' U C p r f σ Q δ W c u t d w)
  intro i hi
  have hh := mem_ageStrip.mp hi
  exact mem_ageStrip.mpr ⟨(show (-10:ℝ) ≤ v by linarith only [hv]).trans hh.1,hh.2⟩

theorem profileIncrement_first {i : ι} (hi : i ∈ ageStrip C t v h)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ 4*r)
    (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    normalFirst (profileIncrement U C p v h r f σ Q δ W c u t d w) i =
      normalFirst (profileValue U C (t+10) (t-h) p r f σ Q δ W c u t d w) i := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hh1 := profileValue_lip (t := t) (B := t-h) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv,hv']) hr (by linarith only [hh]) u d w
  have hh2 := profileValue_lip (t := t) (B := t-v) (A := t+10) hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp
    (by linarith only [hv]) hr (by linarith only [hv',hh]) u d w
  have hz : i ∉ (↑(ageStrip C t (-10) v) : Set ι) := fun hi' =>
    (mem_ageStrip.mp hi).1.not_gt (mem_ageStrip.mp hi').2
  unfold profileIncrement
  rw [normalFirst_sub (euclideanLipSq_memLp (by positivity) hh1)
    (euclideanLipSq_memLp (by positivity) hh2),
    normalFirst_depends (euclideanLipSq_lipschitz (by positivity) hh2).continuous.measurable
      (profileValue_depends hv U C p r f σ Q δ W c u t d w) hz,sub_zero]

end FPP3
