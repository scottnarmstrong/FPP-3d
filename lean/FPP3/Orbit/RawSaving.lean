module

public import FPP3.Orbit.SavingScale
public import FPP3.Scaling.CommonLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Midpoint savings in the original metric on any probability space
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {u : ℝ} {e : Pt 2}

noncomputable def passageMean (P : Measure Ω) (W : Ω → WhiteNoiseConfig (Pt 2))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (e : Pt 2) (n : ℝ) : ℝ :=
  ∫ ω, passageTime (convolutionDensity f σ (W ω)) 0 (n • e) ∂P

theorem canonical_bias (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u) (hn : 0 ≤ n) :
    axisBias (P.map W) f (fun z => σ z / u) n = passageMean P W f σ e n / u - n := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  let : IsProbabilityMeasure (P.map W) := isProbabilityMeasure hμ
  have hi := (passage_memLp hμ hf hσ (M := b)
    (fun z => ⟨ha.le.trans (hb z).1,(hb z).2⟩) 0 (n • e₁) 1).integrable le_rfl
  have hd : dist 0 (n • e) = n := by
    rw [dist_zero_left,norm_smul,he,mul_one,Real.norm_eq_abs,abs_of_nonneg hn]
  have hid := identDistrib_passage_axis (by decide : 1 ≤ 2) hμ hrad hf hσ
    ⟨a,b,ha,hb⟩ 0 (n • e)
  rw [hd] at hid
  rw [passageMean,(passage_identDistrib hW hμ hf hσ 0 (n • e)).integral_eq,hid.integral_eq]
  simp only [axisBias,axialError,passageTime_div_response f σ hu,id_eq]
  simp only [id_eq] at hi
  rw [integral_sub (hi.div_const u) (integrable_const n),integral_div,
    integral_const,probReal_univ,one_smul]

theorem canonical_saving (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u) (hn : 0 ≤ n) :
    midpointSaving (axisBias (P.map W) f (fun z => σ z / u)) n =
      midpointSaving (passageMean P W f σ e) n / u := by
  have hm := saving_affine (passageMean P W f σ e) 1 u n
  rw [← hm]
  simp only [midpointSaving,one_mul,canonical_bias hW hrad hf hσ ha hb he hu hn,
    canonical_bias hW hrad hf hσ ha hb he hu (add_nonneg hn hn)]

theorem canonical_saving_ratio (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u) (ht : 0 < t) (hn : 0 ≤ n) :
    let B := midpointSaving (axisBias (P.map W) f (fun z => σ z / u))
    let S := midpointSaving (passageMean P W f σ e)
    B (t*n) / B n = S (t*n) / S n := by
  dsimp only
  rw [canonical_saving hW hrad hf hσ ha hb he hu hn,
    canonical_saving hW hrad hf hσ ha hb he hu (mul_nonneg ht.le hn),
    div_div_div_cancel_right₀ hu.ne']

end FPP3
