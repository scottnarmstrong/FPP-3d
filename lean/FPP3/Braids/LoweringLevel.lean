module

public import FPP3.Braids.ForcingGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform probability cost of the localized conditioning
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}


theorem local_tail_floor (U : ℝ) :
    ∃ c : ℝ, 0 < c ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν (1/5) i → ∀ H ≤ U, c ≤ unitTail (scaleLaw ν (1/5) i) H := by
  obtain ⟨K,α,T,_,_,_,hg⟩ := rate_growth (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  let V := max T U
  refine ⟨exp (-(K*V^α)),exp_pos _,?_⟩
  intro ν hν i hi H hH
  refine le_trans ?_ (unitTail_antitone (scaleLaw ν (1/5) i)
    (hH.trans (le_max_right T U)))
  rw [unitTail_eq hν (by norm_num) (by norm_num) hi]
  exact exp_le_exp.mpr (neg_le_neg ((hg ν hν i hi).2 V (le_max_left _ _)).2)

def LoweringLevel (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (H ε ζ c : ℝ) : Prop :=
  (r:ℝ) ≤ 1 ∧ 2 ≤ H ∧ ∀ t z,
    c ≤ 4/5 * (ν : Measure RationalField).real (forcedCrossing ν hr t z H) ∧
    (ν : Measure RationalField).real (forcedFailure ν hr t z H ε ζ) ≤
      (ν : Measure RationalField).real (forcedCrossing ν hr t z H)/10

theorem FastCrossingLaw.level (hν : MomentLimit ν) (hi : NearRecord ν (1/5) i)
    (hH : 2 ≤ H) (h : FastCrossingLaw (scaleLaw ν (1/5) i) H ε ζ (1/20))
    (hc : c ≤ unitTail (scaleLaw ν (1/5) i) H) :
    LoweringLevel ν (sub_pos.mpr i.property) H ε ζ (c/2) := by
  refine ⟨by rw [stepSize_rat]; exact hi.1,hH,?_⟩
  intro t z
  have he := localField_preserving hν t z i
  have hh := h (-5)
  rw [show (-5:ℚ)+1 = -4 by norm_num] at hh
  have hf := (measureReal_mono (μ:=(scaleLaw ν (1/5) i : Measure RationalField))
    (confinedFailure_subset (-5) H ε ζ)).trans hh.1
  have hp := unitTail_nonneg (scaleLaw ν (1/5) i) H
  have hm := ballCrossing_measurable (by norm_num : (-5:ℚ) < -4) (H/8) (-H)
  have hn := interiorInfo_le _ _ _ _ (confinedFailure_interior (-5) H ε ζ)
  unfold forcedCrossing forcedFailure
  simp only [measureReal_def,he.measure_preimage hm.nullMeasurableSet,
    he.measure_preimage hn.nullMeasurableSet]
  simp only [← measureReal_def]
  constructor <;> linarith only [hh.2,hf,hp,hc]

theorem lowering_levels :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∀ᶠ S : ℝ in atTop, ∃ U c : ℝ, 0 < c ∧ ∀ ν : ProbabilityMeasure RationalField,
        MomentLimit ν → ∀ i, NearRecord ν (1/5) i → ∃ H ∈ Icc S U,
          LoweringLevel ν (sub_pos.mpr i.property) H ε ζ c := by
  obtain ⟨ε₀,h₀,he⟩ := fast_meeting_bound (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' ζ hζ hζ'
  filter_upwards [he ε hε hε' ζ hζ hζ' (1/20) (by norm_num),eventually_ge_atTop (2:ℝ)]
    with S hS hs
  obtain ⟨U,hU⟩ := hS
  obtain ⟨c,hc,ht⟩ := local_tail_floor U
  refine ⟨U,c/2,half_pos hc,?_⟩
  intro ν hν i hi
  obtain ⟨H,hH,hh⟩ := hU _ hν i hi
  exact ⟨H,hH,hh.level hν hi (hs.trans hH.1) (ht ν hν i hi H hH.2)⟩

end FPP3
