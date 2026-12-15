module

public import FPP3.Braids.EndpointDiscount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting close pairs to a smaller record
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
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {f g : ℝ → ℝ}

theorem shrink_interval (hu : 0 < u) (ht : l ∈ Icc (a/u) (b/u)) :
    l/u⁻¹ ∈ Icc a b := by
  rw [div_inv_eq_mul]
  exact ⟨(div_le_iff₀ hu).mp ht.1,(le_div_iff₀ hu).mp ht.2⟩

theorem shrink_tracks (h : TracksIn a b B w) (hu : 0 < u) (hW : 0 < W) :
    TracksIn (a/u) (b/u) (B/W) (stretchTrack u⁻¹ W⁻¹ w) := by
  intro l hl
  rw [stretchTrack,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hW),inv_mul_eq_div]
  exact div_le_div_of_nonneg_right (h _ (shrink_interval hu hl)) hW.le

theorem CloseTracks.shrink (h : CloseTracks a b B δ w w') (hu : 0 < u) (hW : 0 < W) :
    CloseTracks (a/u) (b/u) (B/W) (δ/W)
      (stretchTrack u⁻¹ W⁻¹ w) (stretchTrack u⁻¹ W⁻¹ w') := by
  refine ⟨shrink_tracks h.1 hu hW,shrink_tracks h.2.1 hu hW,?_⟩
  intro l hl
  rw [stretchTrack,stretchTrack,stretch_distance (inv_pos.mpr hW),inv_mul_eq_div]
  exact div_le_div_of_nonneg_right (h.2.2 _ (shrink_interval hu hl)) hW.le

theorem shrink_total_budget (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hab : a ≤ b)
    (h : ActionLe X w (Icc a b) a b D) :
    ActionLe (stretchField hu W Q X) (stretchTrack u⁻¹ W⁻¹ w)
      (Icc (a/u) (b/u)) (a/u) (b/u) (D/Q) := by
  rw [show D/Q = Q⁻¹*D by rw [inv_mul_eq_div]]
  refine shrink_action hu hW hQ (div_le_div_of_nonneg_right hab hu.le) ?_
  simpa only [mul_div_cancel₀ _ hu.ne'] using h

theorem shrink_closePair (ν : ProbabilityMeasure RationalField)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hab : a ≤ b) (H D δ : ℝ) :
    (fieldPairLaw ν).real (closePair a b H D δ) ≤
      (fieldPairLaw (stretchLaw ν hu W Q)).real
        (closePair (a/u) (b/u) (H/W) (D/Q) (δ/W)) := by
  have he := stretch_preserving ν hu W Q
  refine ENNReal.toReal_mono (measure_ne_top _ _)
    ((measure_mono ?_).trans ((he.prod he).measure_preimage_le _))
  rintro V ⟨w,w',hc,ha,hb⟩
  exact ⟨_,_,hc.shrink hu hW,shrink_total_budget hu hW hQ hab ha,
    shrink_total_budget hu hW hQ hab hb⟩

end FPP3
