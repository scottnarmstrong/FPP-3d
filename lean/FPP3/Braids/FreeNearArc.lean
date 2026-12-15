module

public import FPP3.Braids.ChordSlack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Optimal prefix and suffix comparisons with a stationary endpoint
-/

public section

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


theorem arrival_stay (hX : RegularField X) (hℓ : 0 ≤ ℓ) (p x : BraidSpace) (ha : 0 ≤ a) :
    arrivalPrice X ℓ p a x ≤ startPenalty ℓ p x + arcCost X 0 a x x := by
  rcases ha.eq_or_lt with rfl | ha
  · rw [arrivalPrice_zero,arcCost_self,add_zero]
  have hh := arrivalPrice_chord hX.1 hX.2.1 hℓ p le_rfl ha x x
  rwa [arrivalPrice_zero,← arcCost_ordered _ ha.le] at hh

theorem departure_stay (hX : RegularField X) (x : BraidSpace) (ha : a ≤ 1) :
    departurePrice X a x ≤ arcCost X a 1 x x := by
  rcases ha.eq_or_lt with rfl | ha
  · rw [departurePrice_one,arcCost_self]
  have hh := departurePrice_chord hX.1 hX.2.1 ha le_rfl x x
  rwa [departurePrice_one,add_zero,← arcCost_ordered _ ha.le] at hh

theorem FreeNear.prefix (h : FreeNear X ℓ p K w) (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) :
    ActionLe X w (Icc 0 a) 0 a (arrivalPrice X ℓ p a (w a) - initialPrice ℓ p w + K) := by
  have he := (freeNear_iff_action hX.1 hu hℓ).mp h
  obtain ⟨_,_,hl,hr,hh⟩ := actionLe_split ha.1 ha.2 he
  have hq := departurePrice_competitor hX.2.1 ha.2 hr
  have hf := freeMinimum_le_through hX.1 hX.2.1 hu hℓ p (w a) ha
  unfold throughPrice at hf
  exact hl.raise (by linarith only [hh,hq,hf])

theorem FreeNear.suffix (h : FreeNear X ℓ p K w) (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) :
    ActionLe X w (Icc a 1) a 1 (departurePrice X a (w a) + K) := by
  have he := (freeNear_iff_action hX.1 hu hℓ).mp h
  obtain ⟨_,_,hl,hr,hh⟩ := actionLe_split ha.1 ha.2 he
  have hp := arrivalPrice_competitor hX.2.1 (zero_le_one.trans hℓ) p ha.1 hl
  have hf := freeMinimum_le_through hX.1 hX.2.1 hu hℓ p (w a) ha
  unfold throughPrice at hf
  exact hr.raise (by linarith only [hh,hp,hf])

theorem FreeNear.prefix_arc (h : FreeNear X ℓ p K w) (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) :
    NearArc X 0 a ℓ K w := by
  have hh := h.prefix hX hu hℓ ha
  have he := h.chord hX hu hℓ
  refine (he.restrict le_rfl ha.2).near ⟨a,right_mem_Icc.mpr ha.1,hh.raise ?_⟩
  have hl := zero_le_one.trans hℓ
  have hc := arrival_stay hX hl p (w a) ha.1
  have ht := (abs_le.mp (startPenalty_lipschitz hl p (w 0) (w a))).1
  unfold initialPrice
  linarith only [hc,ht]

theorem FreeNear.suffix_arc (h : FreeNear X ℓ p K w) (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1) :
    NearArc X a 1 0 K w := by
  have hh := h.suffix hX hu hℓ ha
  have he := h.chord hX hu hℓ
  refine (he.restrict ha.1 le_rfl).near ⟨a,left_mem_Icc.mpr ha.2,hh.raise ?_⟩
  rw [zero_mul,add_zero]
  exact add_le_add (departure_stay hX _ ha.2) le_rfl

end FPP3
