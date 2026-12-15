module

public import FPP3.Braids.MeasuredTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Minimum costs and statistics under a closed entrance constraint
-/

@[expose] public section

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


def gateCosts (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ) (S : Set BraidSpace) :
    Set ℝ := {v | ∃ w : RationalTrajectory, RegularTrack 0 1 w ∧ w a ∈ S ∧
      ActionLe X w (Icc 0 1) 0 1 (v - initialPrice ℓ p w)}

noncomputable def gateMinimum (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (S : Set BraidSpace) : ℝ := sInf (gateCosts X ℓ p a S)

def GateOptimum (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (S : Set BraidSpace) (w : RationalTrajectory) : Prop :=
  RegularTrack 0 1 w ∧ w a ∈ S ∧
    ActionLe X w (Icc 0 1) 0 1 (gateMinimum X ℓ p a S - initialPrice ℓ p w)

noncomputable def gateStatistic (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (S : Set BraidSpace) (A : RationalTrajectory → ℝ) : ℝ :=
  sInf (A '' {w | GateOptimum X ℓ p a S w})

theorem gateMinimum_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) :
    Measurable (fun ω => gateMinimum (G ω) ℓ p a (familyGate (G ω) ℓ p q a (F ω) R d₀)) := by
  let S (ω : Ω) := familyGate (G ω) ℓ p q a (F ω) R d₀
  refine measurable_real_infimum (U:=fun ω => gateCosts (G ω) ℓ p a (S ω)) fun v => ?_
  have he : {ω | ∃ u ∈ gateCosts (G ω) ℓ p a (S ω), u ≤ v} =
      {ω | v ∈ gateCosts (G ω) ℓ p a (S ω)} := by
    ext ω
    constructor
    · rintro ⟨u,⟨w,hw,hs,hu⟩,hv⟩
      exact ⟨w,hw,hs,hu.raise (sub_le_sub hv le_rfl)⟩
    exact fun h => ⟨v,h,le_rfl⟩
  rw [he]
  exact measurable_track 0 1
    (measured_gate_objective hg hf (V:=fun _ => v) measurable_const ℓ p q a R d₀)

theorem gateStatistic_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) {A : RationalTrajectory → ℝ} (ha : Continuous A) :
    Measurable (fun ω => gateStatistic (G ω) ℓ p a (familyGate (G ω) ℓ p q a (F ω) R d₀) A) := by
  let S (ω : Ω) := familyGate (G ω) ℓ p q a (F ω) R d₀
  let U (ω : Ω) := A '' {w | GateOptimum (G ω) ℓ p a (S ω) w}
  have hm := gateMinimum_measurable hg hf ℓ p q a R d₀
  refine measurable_real_infimum (U:=U) fun v => ?_
  let J (ω : Ω) (w : RationalTrajectory) : Prop :=
    (w a ∈ S ω ∧ ActionLe (G ω) w (Icc 0 1) 0 1
      (gateMinimum (G ω) ℓ p a (S ω) - initialPrice ℓ p w)) ∧ A w ≤ v
  have he : {ω | ∃ u ∈ U ω, u ≤ v} = {ω | ∃ w, RegularTrack 0 1 w ∧ J ω w} := by
    ext ω
    constructor
    · rintro ⟨_,⟨w,⟨hw,hh⟩,rfl⟩,hv⟩
      exact ⟨w,hw,hh,hv⟩
    rintro ⟨w,hw,hh,hv⟩
    exact ⟨_,⟨w,⟨hw,hh⟩,rfl⟩,hv⟩
  rw [he]
  exact measurable_track 0 1 (J:=J) fun L =>
    (measured_gate_objective hg hf hm ℓ p q a R d₀ L).and (measured_track_statistic ha v L)

end FPP3
