module

public import FPP3.Braids.OrientedArc
public import FPP3.Braids.PricedArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Near geodesics with a Lipschitz price at one end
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


def NearArc (X : RationalField) (a b : ℚ) (v K : ℝ) (w : RationalTrajectory) : Prop :=
  (∀ i j l : ℚ, a ≤ i → i < j → j < l → l ≤ b →
    rationalCost X i j (w i) (w j) + rationalCost X j l (w j) (w l) ≤
      rationalCost X i l (w i) (w l) + K) ∧
  ∀ t ∈ Icc a b, ∃ s ∈ Icc a b,
    arcCost X a t (w a) (w t) + arcCost X t b (w t) (w b) ≤
      arcCost X a b (w s) (w s) + v*dist (w a) (w b) + K

theorem PricedArc.near (h : PricedArc X a b v w) : NearArc X a b v 0 w := by
  refine ⟨fun i j l ha hij hjl hb => (h.1 _ _ _ ha hij hjl hb).le.trans_eq
    (add_zero _).symm,?_⟩
  intro t ht
  rcases (ht.1.trans ht.2).eq_or_lt with he | hab
  · have hh := le_antisymm ht.1 (ht.2.trans_eq he.symm)
    subst t
    subst b
    exact ⟨a,⟨le_rfl,le_rfl⟩,by simp [arcCost_self]⟩
  obtain ⟨s,hs,hc⟩ := h.2 hab
  refine ⟨s,hs,?_⟩
  rw [arcCost_ordered X hab.le,add_zero]
  refine le_trans ?_ hc
  rcases ht.1.eq_or_lt with he | ha
  · subst t
    rw [arcCost_self,zero_add,arcCost_ordered X hab.le]
  rcases ht.2.eq_or_lt with he | hb
  · subst t
    rw [arcCost_self,add_zero,arcCost_ordered X hab.le]
  rw [arcCost_ordered X ha.le,arcCost_ordered X hb.le,h.1 _ _ _ le_rfl ha hb le_rfl]

def ArcEnds (a b s l : ℚ) := (a = s ∧ b = l) ∨ (b = s ∧ a = l)

theorem ArcEnds.mem (he : ArcEnds a b s l) (hab : a ≤ b) :
    s ∈ Icc a b ∧ l ∈ Icc a b := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact ⟨left_mem_Icc.mpr hab,right_mem_Icc.mpr hab⟩
  exact ⟨right_mem_Icc.mpr hab,left_mem_Icc.mpr hab⟩

theorem NearArc.whole (h : NearArc X a b v K w) (he : ArcEnds a b s l)
    (ht : t ∈ Icc a b) :
    ∃ m ∈ Icc a b, arcCost X s t (w s) (w t) + arcCost X t l (w t) (w l) ≤
      arcCost X s l (w m) (w m) + v*dist (w s) (w l) + K := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact h.2 t ht
  obtain ⟨m,hm,hc⟩ := h.2 t ht
  refine ⟨m,hm,?_⟩
  rw [arcCost_comm X b t,arcCost_comm X t a,arcCost_comm X b a,dist_comm (w b),add_comm
    (arcCost X t b (w t) (w b))]
  exact hc

end FPP3
