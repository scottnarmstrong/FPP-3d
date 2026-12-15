module

public import FPP3.Braids.ThroughNear
public import FPP3.Braids.StrictPrefixes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Near minimizers with strictly ordered entrance delays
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


theorem Arrives.splice (hw : Arrives X ℓ p a x w) (ha : 0 ≤ a) (w' : RationalTrajectory) :
    Arrives X ℓ p a x (pathSplice a w w') := by
  refine ⟨(pathSplice_left _ _ _ le_rfl).trans hw.1,?_⟩
  rw [initialPrice,pathSplice_left _ _ _ ha]
  exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr ha) (right_mem_Icc.mpr ha)
    hw.2 (fun _ hi => (pathSplice_left a w w' hi.2).symm)

theorem through_arrival (hX : RegularField X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hu : throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + τ₀) :
    ∃ w, Arrives X ℓ p a x w ∧ FreeNear X ℓ p τ₀ w := by
  obtain ⟨u,hu'⟩ := arrivalPrice_witness hX.1 hX.2.1 (zero_le_one.trans hℓ) p x ha.1
  obtain ⟨z,hz⟩ := departurePrice_witness hX.1 hX.2.1 x ha.2
  exact ⟨_,hu'.splice ha.1 z,freeNear_of_action h hℓ
    ((hu'.join hz hX.1 ha).raise (sub_le_sub hu le_rfl))⟩

theorem FreeNear.strict (hw : FreeNear X ℓ p 0 w)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hc : freeMinimum X ℓ p - freeMinimum X ℓ q < c₀) :
    entranceDelay X ℓ p q a (w a) < c₀ :=
  lt_of_le_of_lt (hw.delay_le hX.1 hX.2.1 h hℓ q ha) (by rwa [add_zero])

theorem FreeNear.rival (hw : FreeNear X ℓ p 0 w)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hc : freeMinimum X ℓ p - freeMinimum X ℓ q < c₀)
    (hy : c₀ < entranceDelay X ℓ p q a y)
    (hu : |throughPrice X ℓ p a (w a) - throughPrice X ℓ p a y| ≤ τ₀) :
    c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q) ≤ τ₀ ∧
    ∃ w', w' a = y ∧ FreeNear X ℓ q τ₀ w' ∧
      Disjoint (trackGraph 0 a w) (trackGraph 0 a w') := by
  have he := hw.through_eq hX.1 hX.2.1 h hℓ ha
  have hv := freeMinimum_le_through hX.1 hX.2.1 h hℓ q y ha
  have hm := hy
  rw [entranceDelay_diff] at hm
  obtain ⟨u,hu',hv'⟩ := through_arrival hX h hℓ ha (x:=y) (p:=q) (τ₀:=τ₀)
    (by linarith only [hm,hc,he,(abs_le.mp hu).1])
  exact ⟨by linarith only [hm,he,hv,(abs_le.mp hu).1],u,hu'.1,hv',
    strict_prefixes (hw.profiles hX.1 hX.2.1 h hℓ ha).1 hu' hX (zero_le_one.trans hℓ)
      ha.1 ((hw.strict hX h hℓ ha hc).trans hy)⟩

end FPP3
