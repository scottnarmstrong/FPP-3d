module

public import FPP3.Braids.HatSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exact field coupling for each hat displacement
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


def HatRelation (N j : ℕ) (e₀ : BraidSpace) (θ : ℝ) (X Y : RationalField) : Prop :=
  let u := hatTime N j
  let v := (N:ℝ) • e₀
  FourSlabRelation (hatTime N (j-1)) u (hatTime N (j+1))
    (-(θ • (e₀-(u:ℝ) • v))) (-(θ • v)) (-(θ • (e₀+(u:ℝ) • v))) (-(θ • (-v))) X Y

theorem hat_coupling (hν : PerturbationLaw ν) (hN : 0 < N) (hj : j ≤ N)
    (e₀ : BraidSpace) (θ : ℝ) :
    ∃ R : Measure (RationalField × RationalField),
      MeasurePreserving Prod.fst R (ν : Measure RationalField) ∧
      MeasurePreserving Prod.snd R (ν : Measure RationalField) ∧
      ∀ᵐ z ∂R, HatRelation N j e₀ θ z.1 z.2 := by
  obtain ⟨hl,hr,_⟩ := hatTime_cut hN hj
  exact four_slab_law hν (hatTime_mem hN _).1 hl hr (hatTime_mem hN _).2 _ _ _ _

noncomputable def hatVariation (N j : ℕ) (e₀ : BraidSpace)
    (w : RationalTrajectory) (θ : ℝ) : ℝ :=
  cutVariation (hatTime N (j-1)) (hatTime N j) (hatTime N (j+1))
    ((N:ℝ) • e₀) (-((N:ℝ) • e₀)) w θ

theorem HatRelation.action (hh : HatRelation N j e₀ θ X Y) (hY : RationalComposes Y)
    (hN : 0 < N) (hj : j ≤ N) (hw : ActionLe X w (Icc 0 1) 0 1 D) :
    ActionLe Y (w+θ • hatTrack N j e₀) (Icc 0 1) 0 1 (D + hatVariation N j e₀ w θ) := by
  obtain ⟨hl,hr,_⟩ := hatTime_cut hN hj
  exact FourSlabRelation.action hY (hatTime_mem hN _).1 hl hr (hatTime_mem hN _).2
    (hatTrack_before hN hj e₀) (hatTrack_after hN hj e₀)
    (peakTrack_left hr _ _ _) (peakTrack_right hl _ _ _) hh hw

end FPP3
