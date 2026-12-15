module

public import FPP3.Braids.GateObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exterior determines each entrance constraint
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


theorem entranceDelay_exterior (N j : ℕ) (ℓ : ℝ) (p q x : BraidSpace) :
    Measurable[hatExteriorInfo N j] (fun X => entranceDelay X ℓ p q (hatTime N (j-1)) x) :=
  (arrivalPrice_exterior N j ℓ p x).sub (arrivalPrice_exterior N j ℓ q x)

theorem familyGate_exterior (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace) (c₀ R d₀ : ℝ) :
    MeasurableSet[hatExteriorInfo N j]
      {X | (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀).Nonempty} :=
  @entranceGate_nonempty RationalField (hatExteriorInfo N j)
    (fun X => entranceDelay X ℓ p q (hatTime N (j-1))) (fun _ => c₀)
    (entranceDelay_exterior N j ℓ p q) measurable_const R d₀

theorem HatRelation.familyGate_eq (hh : HatRelation N j e₀ ξ X Y)
    (ℓ : ℝ) (p q : BraidSpace) (c₀ R d₀ : ℝ) :
    familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀ =
      familyGate Y ℓ p q (hatTime N (j-1)) c₀ R d₀ := by
  have he : entranceDelay X ℓ p q (hatTime N (j-1)) =
      entranceDelay Y ℓ p q (hatTime N (j-1)) :=
    funext fun x => hatExterior_fixed (entranceDelay_exterior N j ℓ p q x) e₀ ξ X Y hh
  rw [familyGate,familyGate,he]

theorem entranceDelay_coordinate (ℓ : ℝ) (p q : BraidSpace) (a : ℚ) (x : BraidSpace) :
    Measurable (fun X => entranceDelay X ℓ p q a x) :=
  exterior_evaluation x (entranceDelay_measurable ℓ p q a) measurable_id (fun _ => rfl)

theorem familyGate_observation {Ω U : Type*} [MeasurableSpace Ω] [TopologicalSpace U]
    {G : Ω → RationalField} {F : Ω → ℝ} (hg : Measurable G) (hf : Measurable F)
    (ℓ : ℝ) (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) {A : U → BraidSpace}
    (ha : Continuous A) (L : Set U) :
    CompactObservation L (fun ω w => A w ∈ familyGate (G ω) ℓ p q a (F ω) R d₀) :=
  entranceGate_observation (g:=fun ω => entranceDelay (G ω) ℓ p q a)
    (fun x => (entranceDelay_coordinate ℓ p q a x).comp hg) hf R d₀ ha L

end FPP3
