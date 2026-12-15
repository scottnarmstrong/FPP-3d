module

public import FPP3.Braids.ConditionalStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A joint exterior may reveal prices and remote trajectories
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}
variable {g₀ : BraidSlice} {z₀ z₁ : PriceTrial}
variable {C₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {g₁ : RationalField → BraidSlice}


theorem concentric_separation (hR : D < R) (p : BraidSpace) :
    ∃ η : ℝ, 0 < η ∧ ∀ x ∈ closedBall p D, ∀ y ∈ (ball p R)ᶜ, 3*η < dist x y := by
  refine ⟨(R-D)/4,by linarith,?_⟩
  intro x hx y hy
  rw [mem_closedBall,dist_comm] at hx
  rw [mem_compl_iff,mem_ball,not_lt,dist_comm] at hy
  linarith only [hx,hy,hR,dist_triangle p x y]

theorem record_stability (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hs : 0 < s) (T : ℝ) (hB : 0 ≤ B) (hD : B < D) (H : ℝ)
    (hδ : 0 < δ) (hℓ : 0 < ℓ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ a b : ℚ, (b:ℝ)-a ∈ Icc s T → ∀ R : ℝ, D < R →
      ∀ g₁ : RationalField → BraidSlice,
      @Measurable _ _ (exteriorInfo a b (ball 0 R)ᶜ) _ g₁ →
      ∀ A : Set RationalField, MeasurableSet[exteriorInfo a b (ball 0 R)ᶜ] A →
      (ν : Measure RationalField).real
        {X | X ∈ A ∧ ¬ PriceStable X a b (g₁ X) B D H τ₀ δ ℓ} ≤
        ε * (ν : Measure RationalField).real A := by
  obtain ⟨τ₀,hτ,hh⟩ := conditional_price_stability hρ hr hs T hB hD H hδ hℓ hε
  refine ⟨τ₀,hτ,?_⟩
  intro ν hν a b ht R hR g₁ hg A hA
  have hab : a < b := by exact_mod_cast (show (a:ℝ) < b from sub_pos.mp (hs.trans_le ht.1))
  have he := hh ν hν a b ht _ isOpen_ball.isClosed_compl (concentric_separation hR 0) g₁ hg A hA
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans he
  filter_upwards [(hν.scaled hr).1] with X hX
  exact fun h => ⟨h.1,(priceFailure_iff hX.2.1 hab.le hℓ).mpr h.2⟩

end FPP3
