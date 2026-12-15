module

public import FPP3.Braids.PerturbationBound
public import FPP3.Braids.TimeLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two independent slabs with separate affine changes of velocity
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


noncomputable def cutPair (a u b : ℚ) (X : RationalField) :
    RationalField × RationalField :=
  (restrictRational a u X,restrictRational u b X)

noncomputable def cutLaw (ν : ProbabilityMeasure RationalField) (a u b : ℚ) :
    Measure (RationalField × RationalField) :=
  ((ν : Measure RationalField).map (restrictRational a u)).prod
    ((ν : Measure RationalField).map (restrictRational u b))

theorem cutPair_preserves (hi : RationalIndependent ν) (a u b : ℚ) :
    MeasurePreserving (cutPair a u b) (ν : Measure RationalField) (cutLaw ν a u b) := by
  have hd : Disjoint (Ioo (a:ℝ) u) (Ioo (u:ℝ) b) :=
    disjoint_left.mpr fun _ h h' => (not_lt_of_ge h.2.le h'.1)
  have h₁ := (restrictRational_continuous a u).measurable
  have h₂ := (restrictRational_continuous u b).measurable
  exact ⟨h₁.prodMk h₂,(two_restrictions hi hd).map_prod_eq_prod_map_map
    h₁.aemeasurable h₂.aemeasurable⟩

noncomputable def cutShift (a u b : ℚ) (p₁ q₁ p₂ q₂ : BraidSpace)
    (V : RationalField × RationalField) : RationalField × RationalField :=
  (restrictRational a u (affineRational (-p₁) (-q₁) V.1),
    restrictRational u b (affineRational (-p₂) (-q₂) V.2))

theorem cutShift_preserves (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (a u b : ℚ) (p₁ q₁ p₂ q₂ : BraidSpace) :
    MeasurePreserving (cutShift a u b p₁ q₁ p₂ q₂) (fieldPairLaw ν) (cutLaw ν a u b) := by
  have hr (l m : ℚ) : MeasurePreserving (restrictRational l m)
      (ν : Measure RationalField) ((ν : Measure RationalField).map (restrictRational l m)) :=
    ⟨(restrictRational_continuous _ _).measurable,rfl⟩
  exact ((hr a u).comp (affineRational_preserves ht hs (-p₁) (-q₁))).prod
    ((hr u b).comp (affineRational_preserves ht hs (-p₂) (-q₂)))

theorem exact_restriction (X : RationalField) (w : RationalTrajectory)
    (a b : ℚ) (D : ℝ) :
    ActionLe (restrictRational a b X) w (Icc a b) a b D ↔ ActionLe X w (Icc a b) a b D :=
  action_restrict (fun l hl => ⟨by exact_mod_cast hl.1,by exact_mod_cast hl.2⟩) _ _ _ _ _

end FPP3
