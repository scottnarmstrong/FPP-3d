module

public import FPP3.Braids.ThroughBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Second moments of the restricted entrance prices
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


noncomputable def gateBudget (ℓ : ℝ) (p : BraidSpace) (R K : ℝ) : ℝ :=
  2*K + (ℓ*(R+‖p‖) + R + ‖p‖ + 2)

theorem gateBudget_nonneg (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (hR : 0 ≤ R) :
    0 ≤ gateBudget ℓ p R K := by
  unfold gateBudget
  positivity

theorem gateMinimum_abs (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hK : 0 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (p : BraidSpace) (hR : 0 ≤ R) (hs : IsCompact S) (hb : ∀ x ∈ S, ‖x‖ ≤ R) :
    |gateMinimum X ℓ p a S| ≤ gateBudget ℓ p R K := by
  have hl := zero_le_one.trans hℓ
  rcases S.eq_empty_or_nonempty with he|hn
  · rw [he,gateMinimum_empty,abs_zero]
    exact gateBudget_nonneg hK hl p hR
  obtain ⟨x,hx⟩ := hn
  have hu := (gateMinimum_le_through hc hX hl ht p hs hx).trans
    (throughPrice_budget hc hX h hK hl ht p (hb x hx))
  have hd := (abs_le.mp (freeMinimum_abs h hℓ (le_refl ‖p‖))).1.trans
    (freeMinimum_le_gate hc hX h hℓ ht p hs ⟨x,hx⟩)
  rw [gateBudget,abs_le]
  have hp : 0 ≤ ℓ*(R+‖p‖) := by positivity
  constructor <;> linarith only [hu,hd,hp,hR,hK,norm_nonneg p]

theorem familyMinimum_abs (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hK : 0 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (p q : BraidSpace) (hR : 0 ≤ R) (c₀ d₀ : ℝ) :
    |familyMinimum X ℓ p q a c₀ R d₀| ≤ gateBudget ℓ p R K :=
  gateMinimum_abs hc hX h hK hℓ ht p hR (familyGate_compact _ _ _ _ _ _ _ _) fun _ hx => hx.1

theorem familyMinimum_memLp (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p q : BraidSpace) (hR : 0 ≤ R) (c₀ d₀ : ℝ) :
    MemLp (fun X => familyMinimum X ℓ p q a c₀ R d₀) 2 (ν : Measure RationalField) := by
  refine ((hν.unitBudget_memLp.const_mul 2).add
    (memLp_const (ℓ*(R+‖p‖) + R + ‖p‖ + 2))).mono
    (familyMinimum_measurable measurable_id measurable_const ℓ p q a R d₀).aestronglyMeasurable ?_
  filter_upwards [hν.regular,hν.unit_budget] with X hX hu
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  exact (familyMinimum_abs hX.1 hX.2.1 hu (zero_le_one.trans (one_le_unitBudget X))
    hℓ ht p q hR c₀ d₀).trans (le_abs_self _)

end FPP3
