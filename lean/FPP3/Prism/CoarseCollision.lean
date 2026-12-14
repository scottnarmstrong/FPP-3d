module

public import FPP3.Prism.Oriented
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Coarse crossings beyond the observation boundary

Use the first visit to the plane at signed displacement q. The observer
has all the noise through signed displacement v from the original plane.
One path supplies the positions in both orientations.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

/-- At τ = 1 this observes through t + v. At τ = -1 it observes from t - v onwards. -/
@[instance_reducible]
noncomputable def crossingInfo (τ t v : ℝ) : MeasurableSpace (WhiteNoiseConfig (Pt 2)) :=
  regionInfo (planePast τ (τ * t + v))

theorem crossingInfo_le (τ t v : ℝ) :
    crossingInfo τ t v ≤ (inferInstance : MeasurableSpace (WhiteNoiseConfig (Pt 2))) :=
  regionInfo_le _

theorem displaced_plane_mem {A τ L : ℝ} {q n i : ℕ} (hτ : |τ| = 1) (hq : (q : ℝ) ≤ A)
    (hu : A + n + q ≤ L) (hi : i < n) :
    A + i ∈ Icc 0 L ∧ A + i + τ * q ∈ Icc 0 L := by
  have hh : (i : ℝ) < n := by exact_mod_cast hi
  rcases (abs_eq zero_le_one).mp hτ with rfl|rfl <;>
    constructor <;> constructor <;> linarith

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem coarse_crossing_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 1 ≤ r₀ ∧
    ∀ (y : Pt 2) {J : Finset ℕ} {r τ ε A v : ℝ} {M n q : ℕ}
      (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
    r₀ ≤ r → r ≤ ‖y‖ → |τ| = 1 → 0 ≤ ε → ε ≤ c / √r →
    (b * ‖y‖ + ε) / a ≤ r / 4 * M →
    J ⊆ Finset.range n → (q : ℝ) ≤ A → A + n + q ≤ Pt.lon y → v + 4 * r ≤ q →
    Measurable s → (∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y) →
    (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
    (∑ i ∈ J, collisionEnergy μ (crossingInfo τ (A + i) v)
      (fun ν => crossingCode M (r / 4) (A + i + τ * q) (Γ (s ν))) univ) ≤
      C * r ^ 2 * variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ +
        J.card * occupationError a b β ‖y‖ r := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨c, C, β, r₀, hc, hC, hβ, hr₀, hcol⟩ :=
    lagged_crossing_collision hμ hp hs hI hσ ha hb hd
  refine ⟨c, C, β, r₀, hc, hC, hβ, hr₀, ?_⟩
  intro y J r τ ε A v M n q Γ s hr hry hτ hε he hM hJ hq hu hv hm hxy hnear
  obtain ⟨K, e, hK, hei, heo, hsum⟩ := order_planes hτ hJ
  let t (i : ℕ) := A + e i + τ * q
  have ht (i) (hi : i ∈ K) : t i ∈ Icc 0 (Pt.lon y) :=
    (displaced_plane_mem hτ hq hu (mem_range.mp (hJ (hei i hi)))).2
  have hgap (i) (hi : i ∈ K) (j) (hj : j ∈ K) (h : i + ⌈7 * r⌉₊ ≤ j) :
      τ * t i + 7 * r ≤ τ * t j := by
    have hh : (i : ℝ) + ⌈7 * r⌉₊ ≤ j := by exact_mod_cast h
    unfold t
    linarith only [hh, Nat.le_ceil (7 * r), heo i hi j hj]
  have hh := hcol y t Γ s hr hry hτ hε he hM ht hgap hm hxy hnear
  rw [hK] at hh
  rw [← hsum]
  refine le_trans (sum_le_sum fun i _ => ?_) hh
  have hle : τ * (A + e i) + v ≤ τ * t i - 4 * r := by
    unfold t
    rcases (abs_eq zero_le_one).mp hτ with rfl|rfl <;> linarith
  exact collisionEnergy_mono (regionInfo_mono (planePast_mono hle)) (regionInfo_le _)
    (crossingCode_measurable hm Γ M (r / 4) (t i)) MeasurableSet.univ

end FPP3
