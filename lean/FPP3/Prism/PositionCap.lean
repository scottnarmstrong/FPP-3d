module

public import FPP3.Prism.CoarseCollision
public import FPP3.Prism.Incidence
import Mathlib.Tactic.Linarith

/-!
# Conditional probabilities of the actual fine position

The observer sees beyond the crossing itself. Move q planes farther
in the observer's orientation and cap a coarse position there. A
short list of labels transfers this cap back to the original position.
The displacement cost is bounded in the average over planes.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

/-- Number of coarse candidates when the two positions are within distance D. -/
noncomputable def nearbyCount (u r D : ℝ) : ℕ :=
  (2 * ⌈2 * (D + u + r / 4) / (r / 4)⌉₊ + 1) ^ 2

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem crossing_position_cap (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 1 ≤ r₀ ∧
    ∀ (y : Pt 2) {J : Finset ℕ} {r τ ε A v u D α : ℝ} {M n q : ℕ}
      (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
    r₀ ≤ r → r ≤ ‖y‖ → |τ| = 1 → 0 ≤ ε → ε ≤ c / √r →
    0 < u → 0 < D → 0 < α → (b * ‖y‖ + ε) / a ≤ u * M →
    J ⊆ Finset.range n → (q : ℝ) ≤ A → A + n + q ≤ Pt.lon y → v + 4 * r ≤ q →
    Measurable s → (∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y) →
    (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
    ∃ G : ℕ → Set (WhiteNoiseConfig (Pt 2)),
      (∀ i ∈ J, MeasurableSet (G i)) ∧
      (∑ i ∈ J, μ.real (G i)ᶜ) ≤
        q * ((b * ‖y‖ + ε) / a) / D +
        (C * r ^ 2 * variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ +
          J.card * occupationError a b β ‖y‖ r) / α ∧
      ∀ i ∈ J, ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (crossingInfo τ (A + i) v)
        (fun w => crossingCode M u (A + i) (Γ (s w))) (G i) g ν ≤ nearbyCount u r D * α := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨c, C, β, r₀, hc, hC, hβ, hr₀, hcol⟩ :=
    coarse_crossing_collision hμ hp hs hI hσ ha hb hd
  refine ⟨c, C, β, r₀, hc, hC, hβ, hr₀, ?_⟩
  intro y J r τ ε A v u D α M n q Γ s hr hry hτ hε he hu hD hα hM hJ hq htop hv hm hxy hnear
  have hr' := zero_lt_one.trans_le (hr₀.trans hr)
  have ht := show 0 < r / 4 by positivity
  let K := (b * ‖y‖ + ε) / a
  let N := ⌈K / (r / 4)⌉₊
  have hN : K ≤ r / 4 * N := (div_le_iff₀' ht).mp (Nat.le_ceil _)
  have hlen (ν) : (Γ (s ν)).length.toReal ≤ K := by
    have hh := near_path_length
      (hσ.continuous.comp (Infra.Example.continuous_convolution f hs ν)).measurable
      ha (fun _ => hb _) hε (hnear ν)
    rw [(hxy _).1, (hxy _).2, dist_zero_left] at hh
    exact hh
  have hh := hcol y Γ s hr hry hτ hε he hN hJ hq htop hv hm hxy hnear
  let Y := fun (t : ℝ) ν => crossingPoint Pt.lon (Γ (s ν)) t
  let B := fun i : ℕ => {ν | D < dist (Y (A + i) ν) (Y (A + i + τ * q) ν)}
  have hB (i) : MeasurableSet (B i) :=
    measurableSet_lt measurable_const ((measurable_of_countable fun k =>
      dist (crossingPoint Pt.lon (Γ k) (A + i)) (crossingPoint Pt.lon (Γ k) (A + i + τ * q))).comp hm)
  have hlo (ν) : Pt.lon ((Γ (s ν)).toFun 0) ≤ A - q := by
    rw [(hxy _).1]
    exact sub_nonneg.mpr hq
  have hhi (ν) : A + n + q ≤ Pt.lon ((Γ (s ν)).toFun 1) := by rwa [(hxy _).2]
  have htail : (∑ i ∈ J, μ.real (B i)) ≤ q * K / D :=
    oriented_lag_tail hm hτ hD hlo hhi hlen hJ
  let fine := fun (i : ℕ) ν => crossingCode M u (A + i) (Γ (s ν))
  let coarse := fun (i : ℕ) ν => crossingCode N (r / 4) (A + i + τ * q) (Γ (s ν))
  let info := fun (i : ℕ) => crossingInfo τ (A + i) v
  obtain ⟨W, hW, hclose⟩ := exists_grid_neighbors M N hu ht D
  have hex (i : ℕ) : ∃ G : Set (WhiteNoiseConfig (Pt 2)), i ∈ J →
      MeasurableSet G ∧ μ.real Gᶜ ≤ μ.real (B i) + collisionEnergy μ (info i) (coarse i) univ / α ∧
      ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (info i) (fine i) G g ν ≤ nearbyCount u r D * α := by
    by_cases hi : i ∈ J
    · obtain ⟨ht₁, ht₂⟩ := displaced_plane_mem hτ hq htop (mem_range.mp (hJ hi))
      have hadj (ν) (hν : ν ∈ (B i)ᶜ) : coarse i ν ∈ W (fine i ν) := by
        have h₁ := crossing_point_bound (hxy (s ν)).1 (hxy _).2 ht₁ ((hlen ν).trans hM)
        have h₂ := crossing_point_bound (hxy (s ν)).1 (hxy _).2 ht₂ ((hlen ν).trans hN)
        exact hclose _ _ h₁ h₂ (le_of_not_gt hν)
      obtain ⟨G, hG, _, hprob, hcap⟩ := exists_incident_cap (P := μ)
        (crossingInfo_le τ (A + i) v) (crossingCode_measurable hm Γ M u (A + i))
        (crossingCode_measurable hm Γ N (r / 4) (A + i + τ * q)) (hB i).compl hα hW hadj
      rw [compl_compl] at hprob
      exact ⟨G, fun _ => ⟨hG, hprob, hcap⟩⟩
    exact ⟨∅, fun h => (hi h).elim⟩
  choose G hG using hex
  refine ⟨G, fun i hi => (hG i hi).1, ?_, fun i hi => (hG i hi).2.2⟩
  refine (sum_le_sum (s := J) fun i hi => (hG i hi).2.1).trans ?_
  rw [sum_add_distrib, ← sum_div]
  exact add_le_add htail (div_le_div_of_nonneg_right hh hα.le)

end FPP3
