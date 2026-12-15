module

public import FPP3.Braids.JumpBox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Putting an admissible jump box into chord coordinates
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
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem jump_box_chord (hs : 0 < s) (hW : 4 * √2 * W ≤ s/128)
    (ht : 16 * (2 * √2 * W) ≤ t) (hp : p₀.IsAdmissible s W 1) :
    ∃ (d : ℝ) (e : Pt 2), s ≤ d ∧ d ≤ 3/2*s ∧ ‖e‖ = 1 ∧
      p₀.center₂ - p₀.center₁ = d • e ∧
      ChordBox p₀.first p₀.center₁ e t (2*√2*W) ∧
      ChordBox p₀.second p₀.center₂ e t (2*√2*W) := by
  have hw : 4 * √(2:ℕ) * W ≤ s/128 := by simpa using hW
  obtain ⟨_,_,hd,hd'⟩ := cubePair_dists hp hs hw
  obtain ⟨ha,hb⟩ := admissible_width hp
  norm_num only [Nat.cast_ofNat] at ha hb
  let d := dist p₀.center₁ p₀.center₂
  have hd₀ := hs.trans_le hd
  refine ⟨d,d⁻¹ • (p₀.center₂ - p₀.center₁),hd,hd',?_,?_,
    chordBox_of_radius (cubePair_isRectBox_first _ hp.2.1) ha ht _,
    chordBox_of_radius (cubePair_isRectBox_second _ hp.2.2.2.1) hb ht _⟩
  · rw [norm_smul,Real.norm_of_nonneg (inv_nonneg.mpr hd₀.le),
      ← dist_eq_norm,dist_comm p₀.center₂]
    exact inv_mul_cancel₀ hd₀.ne'
  exact (smul_inv_smul₀ hd₀.ne' _).symm

end FPP3
