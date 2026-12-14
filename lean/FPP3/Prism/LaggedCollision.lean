module

public import FPP3.Prism.PlaneWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Collision estimate for actual rounded crossings

The observed half-space ends four radii short of the target plane.
Any measurably indexed countable family of sufficiently accurate paths
can be used. The result holds for either orientation and any finite
number of planes with the stated spacing.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open IsotropicVariance.Paper
open scoped Distributions ENNReal

namespace FPP3

/-- Error per plane from the uniform occupation estimate. -/
noncomputable def occupationError (a b β n r : ℝ) : ℝ :=
  2 * ((⌈3 * (1 + (b * n + 1) / a)⌉₊ : ℝ) ^ 3 * (1 / 2) ^ ⌈β * r⌉₊)

theorem nearCurve_tolerance_mono {m : ℕ} {ρ : Pt m → ℝ} {γ : RectifiableCurve (Pt m)}
    {δ ε : ℝ} (h : NearCurve ρ δ γ) (he : δ ≤ ε) : NearCurve ρ ε γ :=
  le_trans h (add_le_add le_rfl (ENNReal.ofReal_le_ofReal he))

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem lagged_crossing_collision (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c C β r₀ : ℝ, 0 < c ∧ 0 < C ∧ 0 < β ∧ 1 ≤ r₀ ∧
    ∀ (y : Pt 2) {J : Finset ℕ} {r τ ε : ℝ} {M : ℕ} (t : ℕ → ℝ)
      (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ),
    r₀ ≤ r → r ≤ ‖y‖ → |τ| = 1 → 0 ≤ ε → ε ≤ c / √r →
    (b * ‖y‖ + ε) / a ≤ r / 4 * M →
    (∀ i ∈ J, t i ∈ Icc 0 (Pt.lon y)) →
    (∀ i ∈ J, ∀ j ∈ J, i + ⌈7 * r⌉₊ ≤ j → τ * t i + 7 * r ≤ τ * t j) →
    Measurable s → (∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y) →
    (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
    (∑ i ∈ J, collisionEnergy μ (regionInfo (planePast τ (τ * t i - 4 * r)))
      (fun ν => crossingCode M (r / 4) (t i) (Γ (s ν))) univ) ≤
      C * r ^ 2 * variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ +
        J.card * occupationError a b β ‖y‖ r := by
  obtain ⟨c, C, β, r₀, hc, hC, hβ, hr₀, hcol⟩ :=
    hit_passage_collision hμ hp hs hI hσ ha hb hd
  let K := Fintype.card (Fin 2 → Fin 32)
  have hK : 0 < K := Fintype.card_pos
  refine ⟨c, K * (8 * C), β, r₀, hc, by positivity, hβ, hr₀, ?_⟩
  intro y J r τ ε M t Γ s hr hry hτ hε he hM ht hgap hm hxy hnear
  have hr' := hr₀.trans hr
  have hpos := zero_lt_one.trans_le hr'
  let w := ⌈7 * r⌉₊
  let S := fun i => planePast τ (τ * t i - 4 * r)
  let T := fun i => planeWindow τ (τ * t i) r
  let D := fun i ν => crossingCode M (r / 4) (t i) (Γ (s ν))
  let z := fun i (g : Grid M) => gridCenter (r / 4) (t i) g
  have hw : 0 < w := Nat.ceil_pos.mpr (by positivity)
  have hsep (i) (g k : Grid M) (h : gridColor g = gridColor k) (hne : k ≠ g) :
      6 * r < dist (z i g) (z i k) := by
    rw [show 6 * r = 24 * (r / 4) by ring]
    exact gridColor_separation (by positivity) _ h hne
  have hhit (i) (hi : i ∈ J) : ∀ᵐ ν ∂μ, ν ∈ (univ : Set _) →
      Hits (convolutionDensity f σ ν) (c / √r) y (z i (D i ν)) (r / 2) := by
    refine Eventually.of_forall fun ν _ => ?_
    have hlen := near_path_length
      (hσ.continuous.comp (Infra.Example.continuous_convolution f hs ν)).measurable
      ha (fun _ => hb _) hε (hnear ν)
    rw [(hxy _).1, (hxy _).2, dist_zero_left] at hlen
    exact crossing_hits_center (hxy _).1 (hxy _).2 (ht i hi) hpos (hlen.trans hM)
      (nearCurve_tolerance_mono (hnear ν) he)
  have hh := hcol y gridColor (S := S) (T := T) (D := D) (G := fun _ => univ)
    hw hr hry (fun _ _ => MeasurableSet.univ)
    (fun i _ => crossingCode_measurable hm Γ M (r / 4) (t i))
    (fun _ _ => planeWindow_disjoint _ _ hpos)
    (fun i hi j hj hij => planeWindow_past (hgap i hi j hj hij) hpos) z
    (fun _ _ _ => planeWindow_contains hτ rfl) (fun i _ => hsep i) hhit
  refine hh.trans (add_le_add ?_ le_rfl)
  let V := variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ
  have hV : 0 ≤ V := variance_nonneg _ _
  have hw' : (w : ℝ) ≤ 8 * r := by
    have hh' := Nat.ceil_lt_add_one (show 0 ≤ 7 * r by positivity)
    unfold w
    linarith
  calc
    (K : ℝ) * (w * C * r * V) ≤ K * (8 * r * C * r * V) := by gcongr
    _ = _ := by unfold V K; ring

end FPP3
