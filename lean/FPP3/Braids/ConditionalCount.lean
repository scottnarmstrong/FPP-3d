module

public import FPP3.Braids.RenewalKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring the deterministic overlap bound to conditional tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} {m₀ m₁ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {ι : Type*} {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {A₀ D₀ : Set Ω} {J₂ : ι → Set Ω} {G₀ : Finset ι}
variable [StandardBorelSpace Ω]


open scoped Classical

def probable (μ : Measure Ω) [IsProbabilityMeasure μ]
    (hm : m₀ ≤ mΩ) (c : ℝ) (A : Set Ω) : Set Ω :=
  {ω | c ≤ (renewal μ hm ω).real A}

theorem measurableSet_probable (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (c : ℝ) (hA : MeasurableSet A₀) :
    MeasurableSet[m₀] (probable μ hm c A₀) :=
  measurableSet_le measurable_const (renewal_measurable μ hm hA)

theorem probable_le (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (c : ℝ) (hD : MeasurableSet[m₀] D₀) (hA : MeasurableSet A₀) :
    c * μ.real (D₀ ∩ probable μ hm c A₀) ≤ μ.real (D₀ ∩ A₀) := by
  have hh := hD.inter (measurableSet_probable μ hm c hA)
  have he := setIntegral_mono_on (integrable_const c).integrableOn
    (renewal_integrable μ hm hA).integrableOn (hm _ hh)
    (fun _ hw => show c ≤ _ from hw.2)
  rw [renewal_integral μ hm hh hA,setIntegral_const,smul_eq_mul,mul_comm] at he
  exact he.trans (measureReal_mono (fun _ hw => ⟨hw.1.1,hw.2⟩))

theorem conditional_count {F : ι → MeasurableSpace Ω} (hF : ∀ i, F i ≤ mΩ)
    (hc : 0 < c) (hD : MeasurableSet D₀) (hD' : ∀ i ∈ G₀, MeasurableSet[F i] D₀)
    (hJ : ∀ i, MeasurableSet (J₂ i))
    (h : ∀ᵐ ω ∂μ, ((G₀.filter fun i => ω ∈ J₂ i).card:ℝ) ≤ C) :
    ∑ i ∈ G₀, μ.real (D₀ ∩ probable μ (hF i) c (J₂ i)) ≤ C/c * μ.real D₀ := by
  rw [div_mul_eq_mul_div,le_div_iff₀ hc,mul_comm,Finset.mul_sum]
  exact (Finset.sum_le_sum fun i hi => probable_le μ (hF i) c (hD' i hi) (hJ i)).trans
    (counted_events hD hJ h)

end FPP3
