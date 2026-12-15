module

public import FPP3.Braids.SharedHatMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of the hat exterior from all interior observations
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


theorem three_restrictions (hi : RationalIndependent ν)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    IndepFun (fun X => (restrictRational 0 a X, restrictRational b 1 X))
      (restrictRational a b) (ν : Measure RationalField) := by
  let τ := panelCuts a b 1
  have hm := panelCuts_mono ha hab hb le_rfl
  have hh := hi (Fin 3) (fun j => (τ j.val:ℝ)) (fun j => (τ (j.val+1):ℝ))
    (panel_disjoint hm 3)
  have he := hh.indepFun_prodMk (fun _ => (restrictRational_continuous _ _).measurable)
    0 2 1 (by decide) (by decide)
  change IndepFun (fun X => (restrictRational ((0:ℚ):ℝ) a X,
    restrictRational b ((1:ℚ):ℝ) X)) (restrictRational a b) (ν : Measure RationalField) at he
  rwa [Rat.cast_zero,Rat.cast_one] at he

theorem hatExterior_independent (hi : RationalIndependent ν) (hN : 0 < N) (hj : j ≤ N) :
    IndepFun (hatExterior N j) (restrictRational (hatTime N (j-1)) (hatTime N (j+1)))
      (ν : Measure RationalField) :=
  three_restrictions hi (hatTime_mem hN _).1 (hatTime_cut hN hj).2.2.le
    (hatTime_mem hN _).2

theorem hatExterior_observations {Z : Type*} [MeasurableSpace Z]
    {G : RationalField → Z} (hi : RationalIndependent ν) (hN : 0 < N) (hj : j ≤ N)
    (hg : Measurable G)
    (he : ∀ X, G (restrictRational (hatTime N (j-1)) (hatTime N (j+1)) X) = G X) :
    IndepFun (hatExterior N j) G (ν : Measure RationalField) := by
  have h := (hatExterior_independent hi hN hj).comp measurable_id hg
  have hh : G ∘ restrictRational (hatTime N (j-1)) (hatTime N (j+1)) = G := funext he
  rwa [Function.id_comp,hh] at h

end FPP3
