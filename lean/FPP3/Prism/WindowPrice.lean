module

public import FPP3.Prism.AgeScale
public import FPP3.Prism.ReferenceLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A projected cone prediction at fixed older data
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

noncomputable def windowPrice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (s A B : ℝ) (r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) : ℝ :=
  priceProfile U r f σ Q δ W c u t d (revealNoise U C s A B ν x)

theorem windowPrice_reference (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    windowPrice U C p A B (cutRight C p B) f σ Q δ W c u t d ν =
      referencePrice U C p A B f σ Q δ W c u t d ν := rfl

theorem windowPrice_shift (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R)
    (hv : ∀ i, (cutIncrement C s A B * (x-y)) i ≠ 0 → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    (windowPrice U C s A B r f σ Q δ W c u t d ν x -
      windowPrice U C s A B r f σ Q δ W c u t d ν y)^2 ≤
        (stripEnergy f a b c D R * s) * (∑ i, (x i - y i)^2) := by
  have hk := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (zero_le_one.trans (hW.trans hR))
  have hh := priceProfile_shift hf hσ ha hb hU hu hD hc hW hR hQ hδ hδ' hv
    r u d (revealNoise U C s A B ν y)
  have he := pow_le_pow_left₀ (abs_nonneg _) hh 2
  rw [sq_abs,sq_sqrt (mul_nonneg hk (Finset.sum_nonneg fun _ _ => sq_nonneg _))] at he
  rw [windowPrice,windowPrice,revealNoise_shift U C s A B ν x y,mul_assoc]
  exact he.trans (mul_le_mul_of_nonneg_left (cutIncrement_sq h hs C (x-y)) hk)

theorem windowPrice_lipschitz (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R) (hB : t - R ≤ B)
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    EuclideanLipSq (stripEnergy f a b c D R * s) (windowPrice U C s A B r f σ Q δ W c u t d ν) := by
  intro x y
  refine windowPrice_shift hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR ?_ r u d ν
  intro i hi
  exact hB.trans (cutIncrement_support (C := C) (i := i) h (left_ne_zero_of_mul hi)).1.le

theorem windowPrice_local (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hs : 0 ≤ s) (h : B ≤ A) (hR : W ≤ R) {S : Set ι}
    (hS : ∀ i, B < Pt.lon (C i) → Pt.lon (C i) ≤ A → i ∉ S → t - R ≤ Pt.lon (C i))
    (r : ι → ℝ) (u : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    UnobservedLipSq (stripEnergy f a b c D R * s) S (windowPrice U C s A B r f σ Q δ W c u t d ν) := by
  intro x y he
  refine windowPrice_shift hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hs h hR ?_ r u d ν
  intro i hi
  have hh : cutIncrement C s A B i ≠ 0 := left_ne_zero_of_mul hi
  have hu' := cutIncrement_support h hh
  exact hS i hu'.1 hu'.2 (fun h => hi (by simp [he h]))

theorem windowPrice_dependsOn (h : B ≤ A) {S : Set ι}
    (hS : ∀ i, B < Pt.lon (C i) → Pt.lon (C i) ≤ A → i ∈ S)
    (s : ℝ) (r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) :
    DependsOn (windowPrice U C s A B r f σ Q δ W c u t d ν) S := by
  intro x y he
  have hh : cutIncrement C s A B * x = cutIncrement C s A B * y := by
    funext i
    by_cases hi : cutIncrement C s A B i = 0
    · simp [hi]
    have hu := cutIncrement_support h hi
    simp only [Pi.mul_apply,he i (hS i hu.1 hu.2)]
  simp only [windowPrice,revealNoise,hh]

end FPP3
