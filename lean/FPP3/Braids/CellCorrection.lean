module

public import FPP3.Braids.RecordCells
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact one-third exponential scale for the kinetic correction on short cells
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}

theorem cell_correction (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C*s^((1:ℝ)/3)) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
          |fieldCorrection (recordField f σ L M j ω) t u x y| ≤ U ω := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := record_cells hμ hrad hf hσ ha hb hX h
  refine ⟨C+1,by positivity,?_⟩
  intro s hs hs' B
  have hp := rpow_pos_of_pos hs ((1:ℝ)/3)
  have he := mul_pos hp (log_pos (by norm_num : (1:ℝ) < 2))
  filter_upwards [hh s hs hs' B,critical_correction h hs (B+s^((2:ℝ)/3)) he f σ] with j hj hk
  intro t u p q htu hp' hq'
  obtain ⟨U,hU,hU',hv⟩ := hj t u p q htu hp' hq'
  have hz : IsOs μ 1 (s^((1:ℝ)/3)) (fun _ => s^((1:ℝ)/3)*log 2) :=
    isOs_const hp le_rfl
  have hz' := isOs_add hU hz (mul_pos hC hp) hp
  rw [← add_one_mul] at hz'
  refine ⟨_,hz',(fun ω => add_nonneg (hU' ω) he.le),?_⟩
  intro ω x y hx hy
  have hx' : ‖x‖ ≤ B+s^((2:ℝ)/3) := by
    linarith only [norm_sub_norm_le x p,hp',show ‖x-p‖ ≤ s^((2:ℝ)/3) by rwa [← dist_eq_norm]]
  have hy' : ‖y‖ ≤ B+s^((2:ℝ)/3) := by
    linarith only [norm_sub_norm_le y q,hq',show ‖y-q‖ ≤ s^((2:ℝ)/3) by rwa [← dist_eq_norm]]
  have h₁ := (abs_le.mp (hk t u x y htu.1 hx' hy' ω))
  have h₂ := (abs_le.mp (hv ω x y hx hy))
  exact abs_le.mpr ⟨by linarith only [h₁.1,h₂.1],by linarith only [h₁.2,h₂.2]⟩

end FPP3
