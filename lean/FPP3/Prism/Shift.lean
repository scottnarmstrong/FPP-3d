module

public import FPP3.Prism.CameronMartin
public import FPP3.Prism.Response
public import FPP3.Prism.Occupation
public import FPP3.PassageLaw
import Mathlib.Tactic.Ring

/-!
# Translating the convolution field around a crossing group

We use a nonnegative test bump with a flat central region. The field shift
is the same everywhere whose unit neighborhood lies in that region.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set
open scoped Distributions

namespace FPP3

variable {m : ℕ} {f u : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}
  {d c R a M L ε : ℝ}

/-- Field response to a smooth Cameron–Martin translation. -/
theorem density_shift (ν : WhiteNoiseConfig (Pt m)) (z : Pt m) :
    convolutionDensity f σ (ν + noiseDisplacement ((-d) • u)) z =
      σ (ν (IsotropicVariance.TestFunction.reflectTranslate f z) -
        d * (∫ y, f (z - y) * u y)) := by
  let φ := IsotropicVariance.TestFunction.reflectTranslate f z
  change σ (ν φ + noiseDisplacement ((-d) • u) φ) = _
  rw [noiseDisplacement_apply]
  have he : (fun y => φ y * ((-d) • u) y) = fun y => (-d) * (f (z - y) * u y) := by
    funext y
    change f (z - y) * (-d * u y) = _
    ring
  rw [he, integral_const_mul, neg_mul, ← sub_eq_add_neg]

theorem bump_convolution (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    {z : Pt m} (hu : ∀ y ∈ Metric.closedBall z 1, u y = a) :
    (∫ y, f (z - y) * u y) = a * (∫ y, f y) := by
  have he : (fun y => f (z - y) * u y) = fun y => a * f (z - y) := by
    funext y
    rw [mul_comm]
    by_cases hz : f (z - y) = 0
    · rw [hz, mul_zero, mul_zero]
    have hn : z - y ∈ Metric.closedBall (0 : Pt m) 1 := hs (subset_tsupport _ hz)
    rw [Metric.mem_closedBall, dist_zero_right, ← dist_eq_norm, dist_comm] at hn
    rw [hu y hn]
  rw [he, integral_const_mul, integral_sub_left_eq_self]

/-- Points in the flat part of the bump with a bounded initial field. -/
def effectiveRegion (f u : 𝓓((⊤ : Opens (Pt m)), ℝ)) (a R : ℝ)
    (ν : WhiteNoiseConfig (Pt m)) : Set (Pt m) :=
  {z | (∀ y ∈ Metric.closedBall z 1, u y = a) ∧
    |ν (IsotropicVariance.TestFunction.reflectTranslate f z)| ≤ R}

/-- The shift improves all passage times and has a quantitative gain
whenever a near minimizer spends enough length in the effective region. -/
theorem visits_shift_gain (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M)
    (hc : 0 < c) (hmono : ∀ x t : ℝ, 0 ≤ t → σ (x - d * t) ≤ σ x)
    (hresp : ∀ x t δ : ℝ, |x| ≤ R → 0 < δ → δ ≤ 1 → δ ≤ t → c * δ + σ (x - d * t) ≤ σ x)
    (ha : 0 < a * (∫ y, f y)) (ha' : a * (∫ y, f y) ≤ 1)
    (hu : ∀ z, 0 ≤ u z) (hL : 0 ≤ L) (hε : 0 ≤ ε)
    (ν : WhiteNoiseConfig (Pt m)) (x y : Pt m) :
    let T := fun w => passageTime (convolutionDensity f σ w) x y
    T (ν + noiseDisplacement ((-d) • u)) ≤ T ν ∧
    (Visits (convolutionDensity f σ ν) x y ε L (effectiveRegion f u a R ν) →
      c * (a * (∫ z, f z)) * L - ε + T (ν + noiseDisplacement ((-d) • u)) ≤ T ν) := by
  intro T
  let ρ := convolutionDensity f σ (ν + noiseDisplacement ((-d) • u))
  have hl (z) : 0 ≤ ρ z := (hb _).1
  have hh (z) : convolutionDensity f σ ν z ≤ M := (hb _).2
  have h (z) : ρ z ≤ convolutionDensity f σ ν z := by
    rw [show ρ z = _ from density_shift ν z]
    exact hmono _ _ (integral_nonneg fun _ => mul_nonneg (hp _) (hu _))
  refine ⟨passageTime_mono hl hh h, fun hv =>
    passageTime_occupation_gain hl hh h (mul_pos hc ha).le hL hε ?_ hv⟩
  intro z hz
  rw [density_shift, bump_convolution hs hz.1]
  exact hresp _ _ _ hz.2 ha ha' le_rfl

end FPP3
