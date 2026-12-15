module

public import FPP3.Braids.SampledInfimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exterior cap for the entrance comparison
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


noncomputable def capProfile (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a b : ℚ)
    (c₀ : ℝ) (x : BraidSpace) : ℝ :=
  min (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x + c₀) + departurePrice X b x

noncomputable def comparisonCap (X : RationalField) (ℓ : ℝ) (p q : BraidSpace)
    (a b : ℚ) (c₀ R : ℝ) : ℝ := sampledInfimum R (capProfile X ℓ p q a b c₀)

theorem capProfile_continuous (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p q : BraidSpace)
    (a b : ℚ) (c₀ : ℝ) : Continuous (capProfile X ℓ p q a b c₀) :=
  ((arrivalPrice_continuous hX hℓ p a).min
    ((arrivalPrice_continuous hX hℓ q a).add continuous_const)).add (departurePrice_continuous hX b)

theorem comparisonCap_attained (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p q : BraidSpace)
    (a b : ℚ) (c₀ : ℝ) (hR : 0 ≤ R) :
    IsLeast (capProfile X ℓ p q a b c₀ '' closedBall (0:BraidSpace) R)
      (comparisonCap X ℓ p q a b c₀ R) :=
  sampledInfimum_attained hR (capProfile_continuous hX hℓ p q a b c₀)

theorem comparisonCap_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a b : ℚ) (R : ℝ) :
    Measurable (fun ω => comparisonCap (G ω) ℓ p q a b (F ω) R) := by
  refine sampledInfimum_measurable (g:=fun ω => capProfile (G ω) ℓ p q a b (F ω)) (fun x => ?_) R
  have ha (p : BraidSpace) : Measurable (fun ω => arrivalPrice (G ω) ℓ p a x) :=
    exterior_evaluation x (arrivalPrice_measurable ℓ p a) hg (fun _ => rfl)
  have hb : Measurable (fun ω => departurePrice (G ω) b x) :=
    exterior_evaluation x (departurePrice_measurable b) hg (fun _ => rfl)
  exact ((ha p).min ((ha q).add hf)).add hb

theorem comparisonCap_exterior (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace) (c₀ R : ℝ) :
    Measurable[hatExteriorInfo N j] (fun X =>
      comparisonCap X ℓ p q (hatTime N (j-1)) (hatTime N (j+1)) c₀ R) := by
  refine @sampledInfimum_measurable RationalField (hatExteriorInfo N j)
    (fun X => capProfile X ℓ p q (hatTime N (j-1)) (hatTime N (j+1)) c₀) (fun x => ?_) R
  exact ((arrivalPrice_exterior N j ℓ p x).min
    ((arrivalPrice_exterior N j ℓ q x).add measurable_const)).add (departurePrice_exterior N j x)

end FPP3
