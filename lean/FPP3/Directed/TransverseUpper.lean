module

public import FPP3.Directed.RestoreTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A Gaussian tail for the full set of near-minimizing sites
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

variable {C δ D : ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)}

/-- Stating the exceptional event separately also works on a probability
space that is not complete. -/
def TubeTail (P : Measure Ω) (W : Ω → WhiteNoiseConfig (Pt 2))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (n D δ C : ℝ) : Prop :=
  ∀ H : ℝ, 0 ≤ H → ∃ E : Set Ω, MeasurableSet E ∧
    P E ≤ ENNReal.ofReal (2 * exp (-(H^2/C))) ∧
    ∀ ω ∉ E, ∀ z : Pt 2,
      let T := passageTime (convolutionDensity f σ (W ω))
      T 0 z + T z (n • e₁) ≤ T 0 (n • e₁) + δ*D → ‖Pt.tr z‖ ≤ H * √(n*D)

theorem AxisTube.gaussian (hn : 0 < n) (hD : 0 < D) (hC : 0 < C)
    (h : AxisTube P W f σ n (δ*D) (C*D)) : TubeTail P W f σ n D δ C := by
  obtain ⟨U,hU,hu⟩ := h
  intro H hH
  have he := measure_ge_le_of_isOs hU zero_lt_one (mul_pos hC hD)
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one,show C*D*(H^2/C) = H^2*D by field_simp] at he
  let E := {ω | H^2*D ≤ U ω}
  refine ⟨toMeasurable P E,measurableSet_toMeasurable _ _,(measure_toMeasurable E).trans_le he,?_⟩
  intro ω hω z _ hz
  have ht : U ω < H^2*D := lt_of_not_ge fun hh => hω (subset_toMeasurable P E hh)
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow,sq_sqrt (mul_pos hn hD).le]
  exact (hu ω z hz).trans ((mul_le_mul_of_nonneg_left ht.le hn.le).trans_eq (by ring))

theorem transverse_upper (hW : IsWhiteNoise W P)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation P W f σ n
      0 < A ∧ TubeTail P W f σ n A δ C := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  obtain ⟨C,hC,hw⟩ := canonical_axis_tubes hμ hf₀ hrad hf hI hσ ha hb hder hsign hδ
  refine ⟨C,hC,?_⟩
  filter_upwards [hw,eventually_gt_atTop 0] with n hh hn
  have he : axisFluctuation P W f σ n = axisFluctuation (P.map W) id f σ n :=
    canonical_axisFluctuation hW hrad hf hσ.continuous ha hb hn.le norm_e₁
  dsimp only
  rw [he]
  exact ⟨hh.1,(hh.2.pullback hW.1).gaussian hn hh.1 hC⟩

end FPP3
