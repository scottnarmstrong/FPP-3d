module

public import FPP3.Prism.AlignedGrid
import Mathlib.Tactic.Linarith

/-!
# Unrestricted collision energy for rounded first visits

The half-space can overlap the crossing by two radii on either side.
Longitudinal progress removes the loss from averaging displacements.
There is no event restriction in the conditional probabilities.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem fine_crossing_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β H r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 0 < H ∧ 1 ≤ r₀ ∧
    ∀ {J : Finset ℕ} {n t r τ ε A v u : ℝ} {M k : ℕ}
      (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
    1 ≤ n → 0 < t → r₀ ≤ r → H * (log (2 + n) * t) ^ 2 ≤ r → r ≤ n →
    |τ| = 1 → 0 ≤ ε → ε ≤ c / √r → 0 < u → u ≤ r → (b * n + ε) / a ≤ u * M →
    J ⊆ Finset.range k → 7 * r ≤ A → A + k + 7 * r ≤ n → v ≤ 2 * r →
    Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
    (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
    (∑ i ∈ J, collisionEnergy μ (crossingInfo τ (A + i) v)
      (fun ν => crossingCode M u (A + i) (Γ (s ν))) univ) ≤
      alignedDegree (a / (4 * b)) *
        (C * r ^ 2 * variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ +
          J.card * occupationError a b β n r) + J.card * (4 * exp (-(t ^ 2))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hb' : 0 < b := ha.trans_le ((hb 0).1.trans (hb 0).2)
  obtain ⟨c, C, β, r₀, hc, hC, hβ, hr₀, hcol⟩ :=
    coarse_crossing_collision hμ hp hs hI hσ ha hb hd
  obtain ⟨H, e, hH, he, _, hshape⟩ :=
    convolution_alignment hμ hrad hs hσ.continuous ha hb zero_lt_one
  refine ⟨min c e, C, β, H, r₀, lt_min hc he, hC, hβ, hH, hr₀, ?_⟩
  intro J n t r τ ε A v u M k Γ s hn ht hr hW hrn hτ hε he' hu hur hM hJ hA hk hv hm hxy hnear
  have hr' := hr₀.trans hr
  have hrp := zero_lt_one.trans_le hr'
  have hec := he'.trans (div_le_div_of_nonneg_right (min_le_left c e) (sqrt_nonneg r))
  have hee := he'.trans ((div_le_self (le_min hc.le he.le) (one_le_sqrt.mpr hr')).trans
    (min_le_right c e))
  obtain ⟨E, hE, hprob, hdir⟩ := hshape hn ht
  have hal (ν) (hν : ν ∉ E) :=
    hdir ν hν hε hee (Γ (s ν)) (hxy _).1 (hxy _).2 (hnear ν)
  let y := n • (e₁ : Pt 2)
  have hy : ‖y‖ = n := by
    rw [show y = _ from rfl, norm_smul, norm_e₁, Real.norm_eq_abs,
      abs_of_nonneg (zero_le_one.trans hn), mul_one]
  have hyl : Pt.lon y = n := by change n * 1 = n; exact mul_one _
  let q := ⌈6 * r⌉₊
  have hq : (q : ℝ) ≤ 7 * r := by
    unfold q
    linarith only [hr', Nat.ceil_lt_add_one (show 0 ≤ 6 * r by positivity)]
  have htop : A + k + q ≤ Pt.lon y := by rw [hyl]; linarith
  have hvq : v + 4 * r ≤ q := by
    unfold q
    linarith only [hv, Nat.le_ceil (6 * r)]
  let N := ⌈((b * n + ε) / a) / (r / 4)⌉₊
  have hN : (b * n + ε) / a ≤ r / 4 * N :=
    (div_le_iff₀' (by positivity : 0 < r / 4)).mp (Nat.le_ceil _)
  have hlen (ν) : (Γ (s ν)).length.toReal ≤ (b * n + ε) / a := by
    have hh := near_path_length
      (hσ.continuous.comp (Infra.Example.continuous_convolution f hs ν)).measurable
      ha (fun _ => hb _) hε (hnear ν)
    rw [(hxy _).1, (hxy _).2, dist_zero_left, hy] at hh
    exact hh
  have hh := hcol y Γ s hr (by rwa [hy]) hτ hε hec (by rw [hy]; exact hN)
    hJ (hq.trans hA) htop hvq hm hxy hnear
  rw [hy] at hh
  let D := fun (i : ℕ) ν => crossingCode M u (A + i) (Γ (s ν))
  let C' := fun (i : ℕ) ν => crossingCode N (r / 4) (A + i + τ * q) (Γ (s ν))
  let F := fun (i : ℕ) => crossingInfo τ (A + i) v
  have hdeg := Nat.cast_nonneg (α := ℝ) (alignedDegree (a / (4 * b)))
  have hi (i) (hi : i ∈ J) : collisionEnergy μ (F i) (D i) univ ≤
      alignedDegree (a / (4 * b)) * collisionEnergy μ (F i) (C' i) univ +
      4 * exp (-(t ^ 2)) := by
    obtain ⟨h₁, h₂⟩ := displaced_plane_mem hτ (hq.trans hA) htop (mem_range.mp (hJ hi))
    have hg : |A + i + τ * q - (A + i)| ≤ 7 * r := by
      rw [add_sub_cancel_left, abs_mul, hτ, one_mul, abs_of_nonneg (Nat.cast_nonneg _)]
      exact hq
    refine (aligned_grid_energy (P := μ) (crossingInfo_le τ (A + i) v)
      hm hxy (show 0 < a / (4 * b) by positivity) hu hur hW h₁ h₂ hg
      (fun ν => (hlen ν).trans hM) (fun ν => (hlen ν).trans hN) hE hal).trans ?_
    exact add_le_add le_rfl (by linarith only [hprob])
  have hs' := sum_le_sum (s := J) hi
  rw [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul] at hs'
  exact hs'.trans (add_le_add (mul_le_mul_of_nonneg_left hh hdeg) le_rfl)

end FPP3
