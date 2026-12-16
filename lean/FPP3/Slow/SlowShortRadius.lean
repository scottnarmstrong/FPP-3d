module

public import FPP3.Slow.EnvelopeProfile
public import FPP3.Slow.SlowMomentBounds
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTubeRadius
public import FPP3.Slow.SlowTubeRoute
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.ShortTubes
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform confinement budgets for short intervals
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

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
variable {R₀ : ℝ}

theorem slow_scaled_radius_budget (hχ : 0 < χ) (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hs : s ≤ 1) (Λ : ℝ) :
    s * slowTubeRadiusBudget χ m b D C₀ Λ ≤ slowTubeRadiusBudget χ m b D C₀ (s*Λ) := by
  have he : slowTubeRadiusBudget χ m b D C₀ (s*Λ) = s * slowTubeRadiusBudget χ m b D C₀ Λ +
      (1-s) * slowTubeRadiusBudget χ m b D C₀ 0 := by
    unfold slowTubeRadiusBudget slowTubeCostBudget slowTubeRouteBudget boxBudget connectionBudget tubeCharge
    ring
  rw [he]
  exact le_add_of_nonneg_right
    (mul_nonneg (sub_nonneg.mpr hs) (slow_tubeRadiusBudget_pos hχ m hb hD hC le_rfl).le)

end

section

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

theorem slow_scale_tubes (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (ha : 0 < a) (ha' : ∀ ω y, a ≤ X.ρ ω y)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hd : 0 < d) (R₀ : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s K : ℝ, 0 < s → s ≤ 1 → 0 < K → s*K^2 = 2*R₀^2 →
      ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (B B' : Set (Pt m)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * slowWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * slowWidth M j n) →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C/s * slowScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + 1 →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let C₀ := tubeReach a b
  have hc : 1 ≤ C₀ := tubeReach_one ha hb
  have hl := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hc))
  obtain ⟨D,hD,he⟩ := slow_extended_profile hm h hb hb' hX hp (mul_pos hl hd)
  refine ⟨_,slow_tubeRadiusBudget_pos h.1.1 m hb hD hc (by positivity : 0 ≤ 2*R₀^2),?_⟩
  intro s K hs hs' hK hR c hc'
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
  obtain ⟨U,hU,hU',ht⟩ := slow_tube_radius hm hA hD h.1.1
    (by linarith only [h.1.2.1]) hj hn₁ rfl hL ha ha' hb hb' hWQ hε'
    (slowWidth_pos h.1 j hn₀) hWn (sq_nonneg K) hw₂ hw' hr hr' g hB hB' hu hv
  refine ⟨U,?_,hU',fun ω u hu' v hv' z hz => ht ω u hu' v hv' z
    (hz.trans (add_le_add le_rfl (le_max_left _ _)))⟩
  have hh := slow_scaled_radius_budget h.1.1 m hb hD hc hs' (K^2)
  rw [hR] at hh
  have hQ := slowScale_pos h.1 j hn₀
  refine hU.mono_scale zero_le_one
    (mul_pos (slow_tubeRadiusBudget_pos h.1.1 m hb hD hc (sq_nonneg K)) hQ) ?_
  exact mul_le_mul_of_nonneg_right ((le_div_iff₀' hs).mpr hh) hQ.le


end

section

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M : SlowParameters} {ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}
open IsotropicVariance.Paper.Proofs.Profiles

theorem slow_canonical_scale_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hd : 0 < d) (R₀ : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s K : ℝ, 0 < s → s ≤ 1 → 0 < K → s*K^2 = 2*R₀^2 →
      ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (B B' : Set (Pt 2)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * slowWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * slowWidth M j n) →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C/s * slowScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          passageTime (convolutionDensity f σ ω) u z + passageTime (convolutionDensity f σ ω) z v ≤ passageTime (convolutionDensity f σ ω) u v + 1 →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j) :=
    h.profile hμ hrad hf hσ ha hb j
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact slow_scale_tubes (by decide : 1 ≤ 2) h ha (fun _ _ => (hb _).1) hb'
    (fun _ _ => (hb _).2) hn hp hd R₀


end

end FPP3
