module

public import FPP3.Prism.GaussianSplice
public import FPP3.Prism.ProfileShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Revealing all coordinates between two depth cutoffs

Lowering the cutoff from A to B adds the terminal innovations in
the interval (B,A] and removes exactly those coordinates from the
remaining noise. The coordinates through B stay hidden.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

noncomputable def cutIncrement (C : ι → Pt 2) (p A B : ℝ) : ι → ℝ :=
  cutRight C p A - cutRight C p B

noncomputable def revealNoise (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    WhiteNoiseConfig (Pt 2) :=
  noiseShift U ν (cutIncrement C p A B * x)

omit [Fintype ι] in
theorem cutIncrement_on {i : ι} (h : B < Pt.lon (C i)) (h' : Pt.lon (C i) ≤ A) (p : ℝ) :
    cutIncrement C p A B i = √p := by
  simp [cutIncrement,cutRight,not_le.mpr h,h']

omit [Fintype ι] in
theorem cutIncrement_support (h : B ≤ A) {i : ι} (hi : cutIncrement C p A B i ≠ 0) :
    B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A := by
  by_cases hx : Pt.lon (C i) ≤ B
  · exact False.elim (hi (by simp [cutIncrement,cutRight,hx,hx.trans h]))
  by_cases hy : Pt.lon (C i) ≤ A
  · exact ⟨not_le.mp hx,hy⟩
  exact False.elim (hi (by simp [cutIncrement,cutRight,hx,hy]))

theorem cutIncrement_sq (h : B ≤ A) (hp : 0 ≤ p) (C : ι → Pt 2) (x : ι → ℝ) :
    (∑ i, (cutIncrement C p A B * x) i ^ 2) ≤ p * ∑ i, x i ^ 2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [Pi.mul_apply,mul_pow]
  by_cases hi : cutIncrement C p A B i = 0
  · rw [hi]
    simpa using mul_nonneg hp (sq_nonneg (x i))
  obtain ⟨h₁,h₂⟩ := cutIncrement_support h hi
  rw [cutIncrement_on h₁ h₂ p,sq_sqrt hp]

omit [Fintype ι] in
theorem cutIncrement_splice (h : B ≤ A) (C : ι → Pt 2) (p : ℝ) (x y : ι → ℝ) :
    cutIncrement C p A B * x + cutRight C p B * y =
      cutRight C p A * gaussianSplice {i | B < Pt.lon (C i)} x y := by
  funext i
  simp only [Pi.add_apply,Pi.mul_apply]
  by_cases hi : Pt.lon (C i) ≤ B
  · rw [gaussianSplice_right (show i ∉ {i | B < Pt.lon (C i)} from not_lt.mpr hi)]
    simp [cutIncrement,cutRight,hi,hi.trans h]
  rw [gaussianSplice_left (show i ∈ {i | B < Pt.lon (C i)} from not_le.mp hi)]
  simp [cutIncrement,cutRight,hi]

theorem revealNoise_self (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    revealNoise U C p A A ν x = ν := by
  simp [revealNoise,cutIncrement,noiseShift]

theorem revealNoise_add (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E : ℝ) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    revealNoise U C p B E (revealNoise U C p A B ν x) x = revealNoise U C p A E ν x := by
  rw [revealNoise,revealNoise,noiseShift_add,← add_mul,cutIncrement,cutIncrement,sub_add_sub_cancel]
  rfl

theorem revealNoise_splice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : E ≤ B) (h' : B ≤ A)
    (ν : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    revealNoise U C p B E (revealNoise U C p A B ν x) y =
      revealNoise U C p A E ν (gaussianSplice {i | B < Pt.lon (C i)} x y) := by
  rw [revealNoise,revealNoise,noiseShift_add,revealNoise]
  congr 1
  funext i
  simp only [Pi.add_apply,Pi.mul_apply]
  by_cases hi : Pt.lon (C i) ≤ B
  · rw [gaussianSplice_right (show i ∉ {i | B < Pt.lon (C i)} from not_lt.mpr hi)]
    simp [cutIncrement,cutRight,hi,hi.trans h']
  rw [gaussianSplice_left (show i ∈ {i | B < Pt.lon (C i)} from not_le.mp hi)]
  simp [cutIncrement,cutRight,hi,show ¬ Pt.lon (C i) ≤ E from fun hh => hi (hh.trans h)]

theorem measurable_revealNoise (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ) :
    Measurable (Function.uncurry (revealNoise U C p A B)) :=
  (measurable_noiseShift U).comp (measurable_fst.prodMk (measurable_const.mul measurable_snd))

end FPP3
