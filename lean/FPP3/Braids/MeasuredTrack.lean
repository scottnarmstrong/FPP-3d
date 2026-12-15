module

public import FPP3.Braids.GateExterior
public import FPP3.Braids.MeasurableInfimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact observations on trajectories of finite square-root modulus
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
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F V : Ω → ℝ}
variable {J : Ω → RationalTrajectory → Prop} {L : Set RationalTrajectory}


theorem measurable_track (a b : ℚ)
    (h : ∀ L, CompactObservation L J) :
    MeasurableSet {ω | ∃ w, RegularTrack a b w ∧ J ω w} := by
  have he : {ω | ∃ w, RegularTrack a b w ∧ J ω w} =
      ⋃ n : ℕ, {ω | ∃ w ∈ pathWindow (Icc a b) univ n n, J ω w} := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨w,hw,hj⟩
      obtain ⟨n,hn⟩ := hw.window
      exact ⟨n,w,hn,hj⟩
    rintro ⟨n,w,hw,hj⟩
    exact ⟨w,⟨_,_,hw⟩,hj⟩
  rw [he]
  exact MeasurableSet.iUnion fun n =>
    (h _).measurable (pathWindow_compact isClosed_univ _ _ _)

theorem measured_track_objective (hg : Measurable G) (hv : Measurable V) (a b : ℚ)
    {A : RationalTrajectory → ℝ} (ha : Continuous A) (L : Set RationalTrajectory) :
    CompactObservation L
      (fun ω w => ActionLe (G ω) w (Icc a b) a b (V ω - A w)) := by
  let T (v : RationalField × ℝ) (w : RationalTrajectory) : Prop :=
    ActionLe v.1 w (Icc a b) a b (v.2 - A w)
  have ht : IsClosed {z : (RationalField × ℝ) × RationalTrajectory | T z.1 z.2} := by
    exact (actionLe_epigraph_closed _ _ _).preimage
      (((continuous_fst.comp continuous_fst).prodMk continuous_snd).prodMk
        ((continuous_snd.comp continuous_fst).sub (ha.comp continuous_snd)))
  exact CompactObservation.closed (T:=T) ht (hg.prodMk hv) L

theorem measured_track_statistic {A : RationalTrajectory → ℝ} (ha : Continuous A)
    (v : ℝ) (L : Set RationalTrajectory) :
    CompactObservation L (fun _ω : Ω => fun w => A w ≤ v) := by
  exact CompactObservation.closed (T:=fun y w => A w ≤ y)
    (isClosed_le (ha.comp continuous_snd) continuous_fst) measurable_const L

theorem measured_gate_objective (hg : Measurable G) (hf : Measurable F) (hv : Measurable V)
    (ℓ : ℝ) (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) (L : Set RationalTrajectory) :
    CompactObservation L (fun ω w => w a ∈ familyGate (G ω) ℓ p q a (F ω) R d₀ ∧
      ActionLe (G ω) w (Icc 0 1) 0 1 (V ω - initialPrice ℓ p w)) :=
  (familyGate_observation hg hf ℓ p q a R d₀ (continuous_apply a) L).and
    (measured_track_objective hg hv 0 1 (initialPrice_continuous ℓ p) L)

end FPP3
