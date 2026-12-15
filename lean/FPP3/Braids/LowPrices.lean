module

public import FPP3.Braids.CutPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Low through-prices after a matching cut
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


def PriceMatch (X Y : RationalField) (ℓ : ℝ) (p p' : BraidSpace) (a : ℚ)
    (T C : ℝ) : Prop :=
  restrictRational a 1 X = restrictRational a 1 Y ∧
  freeMinimum Y ℓ p' = freeMinimum X ℓ p + C ∧
  ∀ x, throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + T ∨
    throughPrice Y ℓ p' a x ≤ freeMinimum Y ℓ p' + T →
      throughPrice Y ℓ p' a x = throughPrice X ℓ p a x + C

theorem PriceMatch.symm (hh : PriceMatch X Y ℓ p p' a T C) :
    PriceMatch Y X ℓ p' p a T (-C) := by
  refine ⟨hh.1.symm,by linarith only [hh.2.1],fun x hx => ?_⟩
  linarith only [hh.2.2 x hx.symm]

theorem CutMatch.through_le (hh : CutMatch X Y ℓ p p' u S T C)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hℓ : 1 ≤ ℓ)
    (hu : 0 ≤ u) (hua : u ≤ a) (ha : a ≤ 1)
    (hp : throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + T) :
    throughPrice Y ℓ p' a x ≤ throughPrice X ℓ p a x + C := by
  obtain ⟨w,hw,hw'⟩ := through_arrival hX hx hℓ ⟨hu.trans hua,ha⟩ hp
  have ht := (hw.split hX.1 hX.2.1 (zero_le_one.trans hℓ) hu hua).2
  have he := restriction_subinterval hh.1 le_rfl (by exact_mod_cast ha : (a:ℝ) ≤ 1)
  have hc := arrivalPrice_extend hY.1 hY.2.1 (zero_le_one.trans hℓ) p' hu hua
    (action_restriction_eq he ht)
  rw [hw.1,hh.2.2.2 _ (hh.2.1 w hw')] at hc
  rw [throughPrice,throughPrice,departurePrice_future hh.1 hua]
  linarith only [hc]

theorem CutMatch.price_match (hh : CutMatch X Y ℓ p p' u S T C)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hℓ : 1 ≤ ℓ)
    (hu : 0 ≤ u) (hua : u ≤ a) (ha : a ≤ 1) (ht : 0 ≤ T) :
    PriceMatch X Y ℓ p p' a T C := by
  have he := restriction_subinterval hh.1 (by exact_mod_cast hua : (u:ℝ) ≤ a)
    (by simp : ((1:ℚ):ℝ) ≤ 1)
  rw [Rat.cast_one] at he
  have hf := hh.minimum hX hY hx hy hℓ ⟨hu,hua.trans ha⟩ ht
  refine ⟨he,hf,fun x hz => ?_⟩
  have hp := hh.through_le hX hY hx hℓ hu hua ha (x:=x)
  have hq := hh.symm.through_le hY hX hy hℓ hu hua ha (x:=x)
  rcases hz with hz|hz
  · have hh' := hp hz
    exact le_antisymm hh' (by linarith only [hq (by linarith only [hz,hf,hh'])])
  have hh' := hq hz
  exact le_antisymm (hp (by linarith only [hz,hf,hh'])) (by linarith only [hh'])

end FPP3
