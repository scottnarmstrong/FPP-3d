module

public import FPP3.Slow.SlowMomentBounds
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTubeRadius
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.CriticalTube
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement on macroscopic slabs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {M : SlowParameters} {a b A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ : ℝ} {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

variable {K : ℝ}

theorem slow_tubes (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (ha : 0 < a) (ha' : ∀ ω y, a ≤ X.ρ ω y)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hd : 0 < d) (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (B B' : Set (Pt m)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * slowWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * slowWidth M j n) →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C * slowScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + max 1 (slowScale M j n) →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let C₀ := tubeReach a b
  have hc : 1 ≤ C₀ := tubeReach_one ha hb
  have hl := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hc))
  obtain ⟨D,hD,he⟩ := slow_extended_profile hm h hb hb' hX hp (mul_pos hl hd)
  refine ⟨_,slow_tubeRadiusBudget_pos h.1.1 m hb hD hc (sq_nonneg K),?_⟩
  intro c hc'
  have hε : 0 < min (1/(1000*(√m+1))) (1/(500*K)) := by positivity
  filter_upwards [he,slow_relative_width h hc' d hε,
    (tendsto_slowAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj hq hA
  intro n r g B B' hn hr hr' hB hB' hu hv
  obtain ⟨hn₁,hw⟩ := hq n hn
  have hn₀ : 0 < n := by linarith only [hn₁]
  obtain ⟨hε',hWn⟩ := eps_le_of_W_le (m := m) hn₀.le
    (hw.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hn₀.le))
  have hw' : 500 * (K * slowWidth M j n) ≤ n := by
    have hh := hw.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) hn₀.le)
    rw [one_div,inv_mul_eq_div,le_div_iff₀ (by positivity)] at hh
    linarith only [hh]
  have hWQ := slowWidth_square h.1 j hn₀
  have hw₂ : (K * slowWidth M j n)^2 ≤ K^2*n*slowScale M j n := by
    rw [mul_pow,hWQ,mul_assoc]
  have hL : boxL m C₀ * n ≤ boxL m C₀ * d * L j := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hn.2 hl.le
  exact slow_tube_radius hm hA hD h.1.1
    (by linarith only [h.1.2.1]) hj hn₁ rfl hL ha ha' hb hb' hWQ hε'
    (slowWidth_pos h.1 j hn₀) hWn (sq_nonneg K) hw₂ hw' hr hr' g hB hB' hu hv

end FPP3
