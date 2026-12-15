module

public import FPP3.Braids.SeparatedGates
public import FPP3.Braids.CompactObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Observation of moving compact entrance constraints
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


variable {Ω U : Type*} [MeasurableSpace Ω] [TopologicalSpace U]

theorem entranceGate_observation {g : Ω → BraidSpace → ℝ} {F : Ω → ℝ}
    (hg : ∀ x, Measurable (fun ω => g ω x)) (hF : Measurable F) (R d₀ : ℝ)
    {A : U → BraidSpace} (ha : Continuous A) (L : Set U) :
    CompactObservation L (fun ω w => A w ∈ entranceGate (g ω) (F ω) R d₀) := by
  let T (v : (ℕ → ℝ) × ℝ) (w : U) : Prop :=
    ‖A w‖ ≤ R ∧ ∀ n : ℕ, v.1 n ≤ v.2 ∨ d₀/2 ≤ dist (denseSeq BraidSpace n) (A w)
  have ht : IsClosed {z : ((ℕ → ℝ) × ℝ) × U | T z.1 z.2} := by
    refine (isClosed_le (ha.comp continuous_snd).norm continuous_const).inter
      (closed_all fun n => ?_)
    exact (isClosed_le ((continuous_apply n).comp (continuous_fst.comp continuous_fst))
      (continuous_snd.comp continuous_fst)).union
        (isClosed_le continuous_const (continuous_const.dist (ha.comp continuous_snd)))
  have hm : Measurable (fun ω => ((fun n : ℕ => g ω (denseSeq BraidSpace n)),F ω)) :=
    (Measurable.of_eval fun n => hg (denseSeq BraidSpace n)).prodMk hF
  exact CompactObservation.closed (T:=T) ht hm L

theorem entranceGate_nonempty {g : Ω → BraidSpace → ℝ} {F : Ω → ℝ}
    (hg : ∀ x, Measurable (fun ω => g ω x)) (hF : Measurable F) (R d₀ : ℝ) :
    MeasurableSet {ω | (entranceGate (g ω) (F ω) R d₀).Nonempty} := by
  have he : {ω | (entranceGate (g ω) (F ω) R d₀).Nonempty} =
      {ω | ∃ x ∈ closedBall (0:BraidSpace) R, x ∈ entranceGate (g ω) (F ω) R d₀} := by
    ext ω
    constructor
    · rintro ⟨x,hx⟩
      exact ⟨x,by rw [mem_closedBall,dist_zero_right]; exact hx.1,hx⟩
    rintro ⟨x,_,hx⟩
    exact ⟨x,hx⟩
  rw [he]
  exact (entranceGate_observation hg hF R d₀ continuous_id _).measurable (isCompact_closedBall _ _)

end FPP3
