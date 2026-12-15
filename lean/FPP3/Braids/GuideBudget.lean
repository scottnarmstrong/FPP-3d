module

public import FPP3.Braids.BlockTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A polynomial cost budget uniform in the band and its schedule
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


def OrdinaryBudget (f : ℝ → ℝ) (T ξ : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
  ∀ a b r k, GuideSchedule a b r k → b-a ≤ 1 → 2*k ≤ guideCap T →
  ∀ z R, R ≤ (2:ℝ)^(guideRank T) * √((r:ℝ)*gaugeEnvelope ν (1/10) r) →
  (ν : Measure RationalField).real {X |
      ¬ BandPrice X a b (closedBall z R) r (f T) (gaugeEnvelope ν (1/10) r)} ≤ ξ

theorem ordinary_budget : ∃ f : ℝ → ℝ, PowerBound f ∧ (∀ t, 1 ≤ f t) ∧
    ∀ ξ > 0, ∀ᶠ T : ℝ in atTop, OrdinaryBudget f T ξ := by
  obtain ⟨K,hK,hg⟩ := gauge_ratio_power (by norm_num : (0:ℝ) < 1/10)
    (by norm_num) (by norm_num : (1:ℝ)/2 < 1)
  obtain ⟨C,hC,h⟩ := box_interpolation (by norm_num : (0:ℝ) < 1/10) (by norm_num)
  have hk := zero_le_one.trans hK
  refine ⟨guideBudget K C,guideBudget_power hk hC.le,guideBudget_one hk C,?_⟩
  intro ξ hξ
  filter_upwards [guideCap_union hξ,eventually_ge_atTop (0:ℝ)] with T ht hT
  intro ν hν a b r k hs hb hk' z R hR
  exact (hs.price_tail hν (hg ν hν) hk hT hk' hb hR (h ν hν) z).trans ht

end FPP3
