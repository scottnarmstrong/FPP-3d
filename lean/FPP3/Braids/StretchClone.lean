module

public import FPP3.Braids.StretchTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint occurrence after a change of units
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

theorem FastTrack.stretch (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hU : W^2 = (u:ℝ)*Q) (h : FastTrack (stretchField hu W Q X) i B v w) :
    FastTrack X (stretchStep hu i) (W*B) (Q*v) (stretchTrack u W w) := by
  refine ⟨h.1.stretch hu hW,?_⟩
  have he : correctedBudget (stretchStep hu i) (Q*v) (stretchTrack u W w) =
      Q*correctedBudget i v w := by
    have hh := (div_eq_iff hQ.ne').mp (stretch_kinetic hu hW hQ hU i (w i.val.1) (w i.val.2))
    unfold correctedBudget
    change kinetic _ (stretchTrack u W w (u*i.val.1)) (stretchTrack u W w (u*i.val.2)) - _ = _
    rw [stretchTrack_eval hu,stretchTrack_eval hu,hh]
    ring
  rw [he]
  exact stretch_action hu hQ i.property.le h.2

theorem stretch_disjoint_hit (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hU : W^2 = (u:ℝ)*Q) (T : Set RationalStep) (B v : ℝ) :
    stretchField hu W Q ⁻¹' fastDisjointHit T B v ⊆
      fastDisjointHit (stretchStep hu '' T) (W*B) (Q*v) := by
  rintro X ⟨i,hi,j,hj,w,w',h₁,h₂,δ,hδ,hg⟩
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  exact ⟨_,mem_image_of_mem _ hi,_,mem_image_of_mem _ hj,_,_,
    FastTrack.stretch hu hW hQ hU h₁,FastTrack.stretch hu hW hQ hU h₂,
    min (u:ℝ) W * δ,by positivity,hg.stretch hu hW⟩

theorem stretch_fast_hit (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hU : W^2 = (u:ℝ)*Q) (T : Set RationalStep) (B v : ℝ) :
    fastHit (stretchStep hu '' T) (W*B) (Q*v) ⊆ stretchField hu W Q ⁻¹' fastHit T B v := by
  rintro X ⟨_,⟨i,hi,rfl⟩,x,y,hx,hy,h⟩
  have he (z : BraidSpace) (hz : ‖z‖ ≤ W*B) : ‖W⁻¹ • z‖ ≤ B := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hW),
      ← div_eq_inv_mul,div_le_iff₀ hW,mul_comm]
    exact hz
  refine ⟨i,hi,_,_,he x hx,he y hy,?_⟩
  rw [stretch_correction hu hW hQ hU,smul_inv_smul₀ hW.ne',smul_inv_smul₀ hW.ne',
    div_le_iff₀ hQ]
  exact h.trans_eq (by ring)

theorem stretch_clone (hν : InterpolatedLimit ν) (hu : 0 < u)
    (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q) (T : Set RationalStep) (B v : ℝ) :
    (stretchLaw ν hu W Q : Measure RationalField).real (fastDisjointHit T B v) ≤
      ((stretchLaw ν hu W Q : Measure RationalField).real (fastHit T B v))^2 := by
  rw [measureReal_def,measureReal_def,stretchLaw_apply ν hu hW hQ,stretchLaw_apply ν hu hW hQ]
  exact (measureReal_mono (stretch_disjoint_hit hu hW hQ hU T B v)).trans
    ((fast_clone hν _ _ _).trans (pow_le_pow_left₀ measureReal_nonneg
      (measureReal_mono (stretch_fast_hit hu hW hQ hU T B v)) _))

theorem record_clone (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hi : stepSize i ≤ 1)
    (T : Set RationalStep) (B v : ℝ) :
    (scaleLaw ν ρ i : Measure RationalField).real (fastDisjointHit T B v) ≤
      ((scaleLaw ν ρ i : Measure RationalField).real (fastHit T B v))^2 := by
  have ht := stepSize_pos i
  have hQ := gaugeEnvelope_pos hν hr ht hi
  exact stretch_clone hν.1 (sub_pos.mpr i.property) (Real.sqrt_pos.mpr (mul_pos ht hQ))
    hQ ((Real.sq_sqrt (mul_pos ht hQ).le).trans (by rw [stepSize_rat])) T B v

end FPP3
