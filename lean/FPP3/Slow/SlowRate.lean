module

public import FPP3.Slow.SlowCrossing
public import FPP3.Braids.RecordLevels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Growth and level selection for a general record law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

theorem RecordModel.tail_positive (hν : RecordModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (H : ℝ) : 0 < unitTail ν H := by
  obtain ⟨K,α,_,_,hh⟩ := slow_confined_tail hρ hr
  obtain ⟨t,ht,he⟩ := ((eventually_ge_atTop H).and hh).exists
  exact (exp_pos _).trans_le ((he _ hν).trans
    ((unitTail_confined hν.1 _ _).trans (unitTail_antitone _ ht)))

theorem RecordModel.rate_mono (hν : RecordModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    : Monotone (unitRate ν) :=
  fun _ _ h => neg_le_neg (Real.log_le_log (RecordModel.tail_positive hν hρ hr _)
    (unitTail_antitone _ h))

theorem RecordModel.tail_eq (hν : RecordModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (H : ℝ) :
    unitTail ν H = exp (-unitRate ν H) := by
  rw [unitRate,neg_neg,Real.exp_log (RecordModel.tail_positive hν hρ hr H)]

theorem RecordModel.rate_lower (hν : RecordModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hH : 2 ≤ H) :
    H/2 ≤ unitRate ν H := by
  have he := unitTail_upper hν.1 (show 0 ≤ H by linarith)
  rw [RecordModel.tail_eq hν hρ hr,← Real.exp_log (by norm_num : (0:ℝ) < 2),← exp_add,
    exp_le_exp] at he
  linarith only [he,hH,Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]

theorem slow_rate_growth (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ K α T : ℝ, 0 < K ∧ 0 < α ∧ 2 ≤ T ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ → RateGrowth (unitRate ν) K α T := by
  obtain ⟨K,α,hK,ha,hh⟩ := slow_confined_tail hρ hr
  obtain ⟨T,ht⟩ := eventually_atTop.1 hh
  refine ⟨K,α,max 2 T,hK,ha,le_max_left _ _,?_⟩
  intro ν hν
  refine ⟨RecordModel.rate_mono hν hρ hr,?_⟩
  intro H hH
  obtain ⟨h₁,h₂⟩ := max_le_iff.mp hH
  have he := (ht H h₂ _ hν).trans (unitTail_confined hν.1 _ _)
  rw [RecordModel.tail_eq hν hρ hr,exp_le_exp] at he
  exact ⟨RecordModel.rate_lower hν hρ hr h₁,by linarith only [he]⟩

theorem slow_record_levels (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ S : ℝ in atTop, ∃ U : ℝ,
        ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
        ∃ H ∈ Icc S U, ∀ ε : ℝ, ε ≤ ε₀ →
          LevelPair (unitRate ν) H ε ζ c := by
  obtain ⟨K,α,T,hK,ha,hT,hh⟩ := slow_rate_growth hρ hr
  obtain ⟨ε₀,hε,he⟩ := rate_levels hK ha hT
  refine ⟨ε₀,hε,?_⟩
  intro ζ hζ hζ'
  obtain ⟨c,hc,h⟩ := he ζ hζ hζ'
  refine ⟨c,hc,?_⟩
  filter_upwards [eventually_ge_atTop T] with S hS
  obtain ⟨U,hU⟩ := h S hS
  exact ⟨U,fun ν hν => hU _ (hh ν hν)⟩

theorem slow_level_probabilities (hν : RecordModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hH : 2 ≤ H) (hK : 0 < K)
    (hl : LevelPair (unitRate ν) H ε ζ K) :
    (unitTail ν ((1-2*ε)*H))^2 ≤
        unitTail ν H * exp (-H/4) ∧
      unitTail ν ((1+ζ/2)*H) ≤
        unitTail ν H * exp (-K*H/2) := by
  have hh := RecordModel.rate_lower hν hρ hr hH
  simp only [RecordModel.tail_eq hν hρ hr,pow_two,← Real.exp_add,Real.exp_le_exp]
  constructor
  · linarith only [hh,hl.1]
  · linarith only [hl.2,mul_le_mul_of_nonneg_left hh hK.le]

end FPP3
