module

public import FPP3.Braids.GateSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Observable restricted slopes with square integrable bounds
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
variable {σ θ : ℝ}


noncomputable def familySlope (σ : ℝ) (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (a : ℚ)
    (c₀ R d₀ : ℝ) (X : RationalField) : ℝ :=
  gateSlope σ N j ℓ p e₀ a (familyGate X ℓ p q a c₀ R d₀) X

theorem familySlope_measurable (hg : Measurable G) (hf : Measurable F) (σ : ℝ) (N j : ℕ) (ℓ : ℝ)
    (p q e₀ : BraidSpace) (a : ℚ) (R d₀ : ℝ) :
    Measurable (fun ω => familySlope σ N j ℓ p q e₀ a (F ω) R d₀ (G ω)) :=
  measurable_const.mul (gateStatistic_measurable hg hf ℓ p q a R d₀
    (continuous_const.mul (hatDot_continuous N j ℓ p e₀)))

theorem familySlope_bound (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (he : ‖e₀‖ = 1)
    (hN : 0 < N) (j : ℕ) (p q : BraidSpace) (c₀ d₀ : ℝ) :
    ∀ w, GateOptimum X ℓ p a (familyGate X ℓ p q a c₀ R d₀) w →
      |hatDot N j ℓ p e₀ w| ≤ ℓ + (4*(N:ℝ))*gateRadius ℓ p R K :=
  fun _ hw => hatDot_abs hN he (zero_le_one.trans hℓ)
    (hw.radius hX.1 hX.2.1 h hK hℓ ht hR (familyGate_compact _ _ _ _ _ _ _ _)
      (fun _ hx => hx.1)) j p

theorem familySlope_abs (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (he : ‖e₀‖ = 1)
    (hN : 0 < N) (j : ℕ) (p q : BraidSpace) (c₀ d₀ : ℝ) (hσ : |σ| = 1) :
    |familySlope σ N j ℓ p q e₀ a c₀ R d₀ X| ≤ ℓ + (4*(N:ℝ))*gateRadius ℓ p R K := by
  have hr := gateRadius_nonneg (zero_le_one.trans hK) (zero_le_one.trans hℓ) p hR
  exact gateSlope_abs hσ (by positivity) (familySlope_bound hX h hK hℓ ht hR he hN j p q c₀ d₀)

theorem familySlope_memLp (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (j : ℕ) (p q : BraidSpace) (c₀ d₀ : ℝ) (hσ : |σ| = 1) :
    MemLp (familySlope σ N j ℓ p q e₀ a c₀ R d₀) 2 (ν : Measure RationalField) := by
  have hm := hν.gateRadius_memLp (zero_le_one.trans hℓ) hR p
  refine ((memLp_const ℓ).add (hm.const_mul (4*(N:ℝ)))).mono
    (familySlope_measurable measurable_id measurable_const σ N j ℓ p q e₀ a R d₀).aestronglyMeasurable ?_
  filter_upwards [hν.regular,hν.unit_budget] with X hX hu
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  exact (familySlope_abs hX hu (one_le_unitBudget X) hℓ ht hR he hN j p q c₀ d₀ hσ).trans
    (le_abs_self _)

end FPP3
