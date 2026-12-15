module

public import FPP3.Braids.MatchedGate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The change in the comparison threshold under a price match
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


theorem PriceMatch.arrival (hp : PriceMatch X Y ℓ p p' a T C)
    (hx : throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + T) :
    arrivalPrice Y ℓ p' a x = arrivalPrice X ℓ p a x + C := by
  have he := hp.2.2 x (Or.inl hx)
  rw [throughPrice,throughPrice,departurePrice_future hp.1 le_rfl] at he
  linarith only [he]

theorem PriceMatch.cap_le (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) (hab : a ≤ b)
    (hu : ControlledWindow X ℓ a b R d₀ B)
    (hw : FreeNear X ℓ p 0 w) (hw' : FreeNear X ℓ q 0 w')
    (hx : ‖w a‖ ≤ R) (hy : ‖w' a‖ ≤ R) (c₀ : ℝ) :
    comparisonCap Y ℓ p' q' a b (c₀+C-D) R ≤ comparisonCap X ℓ p q a b c₀ R + C := by
  have hl := zero_le_one.trans hℓ
  have hr := (norm_nonneg _).trans hx
  obtain ⟨x,hz,he⟩ := (comparisonCap_attained hX.2.1 hl p q a b c₀ hr).1
  have hc := (comparisonCap_attained hY.2.1 hl p' q' a b (c₀+C-D) hr).2
    (mem_image_of_mem _ hz)
  have ht := hu.cap_upper hX h hℓ ha hw hw' hx hy c₀
  rw [mem_closedBall,dist_zero_right] at hz
  have hd := (abs_le.mp (hu.2 x hz).1).2
  refine hc.trans ?_
  rw [capProfile] at he ⊢
  rw [← departurePrice_future hp.1 hab]
  rcases min_choice (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x + c₀) with h₁|h₁
  · rw [h₁] at he
    have hu' := ht.trans (min_le_left _ _)
    have h₂ := hp.arrival (x:=x) (by unfold throughPrice; linarith only [he,hu',hd,hB])
    linarith only [h₂,he,min_le_left (arrivalPrice Y ℓ p' a x)
      (arrivalPrice Y ℓ q' a x + (c₀+C-D))]
  rw [h₁] at he
  have hu' := ht.trans (min_le_right _ _)
  have h₂ := hq.arrival (x:=x) (by unfold throughPrice; linarith only [he,hu',hd,hB])
  linarith only [h₂,he,min_le_right (arrivalPrice Y ℓ p' a x)
    (arrivalPrice Y ℓ q' a x + (c₀+C-D))]

end FPP3
