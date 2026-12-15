module

public import FPP3.Braids.RecordExchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving a route to a translated space-time window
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem translated_cost (o : ℚ) (p : BraidSpace) (X : RationalField)
    (a b : ℚ) (x y : BraidSpace) :
    rationalCost (translateRational o p X) a b x y =
      rationalCost X (a+o) (b+o) (x+p) (y+p) := by
  by_cases hab : a < b
  · rw [rationalCost_apply _ hab,rationalCost_apply _ (add_lt_add_left hab o)]
    rfl
  simp [rationalCost,hab]

theorem translated_action (hab : a ≤ b)
    (h : ActionLe (translateRational o p X) w (Icc a b) a b D) :
    ActionLe X (fun t => w (t-o)+p) (Icc (a+o) (b+o)) (a+o) (b+o) D := by
  obtain ⟨q,hq,hq'⟩ := (actionLe_interval_iff hab).mp h
  refine actionLe_of_budget ⟨fun t => q (t-o),?_,?_⟩
  · simpa only [add_sub_cancel_right] using hq
  intro l hl m hm hlm
  have he (t : ℚ) (ht : t ∈ Icc (a+o) (b+o)) : t-o ∈ Icc a b :=
    ⟨(le_sub_iff_add_le).mpr ht.1,(sub_le_iff_le_add).mpr ht.2⟩
  have hu := sub_lt_sub_right hlm o
  have hh : rationalCost (translateRational o p X) (l-o) (m-o) (w (l-o)) (w (m-o)) ≤
      q (m-o)-q (l-o) := by
    rw [rationalCost_apply _ hu]
    exact hq' _ (he _ hl) _ (he _ hm) hu
  rw [translated_cost,sub_add_cancel,sub_add_cancel,rationalCost_apply _ hlm] at hh
  exact hh

theorem confinedCrossing_witness (h : X ∈ confinedCrossing E a b x y D) :
    ∃ w, w a = x ∧ w b = y ∧ (∀ t ∈ Icc a b, w t ∈ E) ∧ ActionLe X w (Icc a b) a b D := by
  obtain ⟨_,w,hw,ha⟩ := mem_iUnion.mp h
  exact ⟨w,hw.1.1,hw.1.2.1,hw.1.2.2,ha⟩

theorem translated_confined (hX : GlobalEnvelope X) (hab : a ≤ b)
    (h : translateRational o p X ∈ confinedCrossing (closedBall 0 B) a b x y D) :
    X ∈ confinedCrossing (closedBall p B) (a+o) (b+o) (x+p) (y+p) D := by
  obtain ⟨w,hw,hw',hs,ha⟩ := confinedCrossing_witness h
  refine (confinedCrossing_iff hX (add_le_add_left hab o)).mpr
    ⟨_,?_,?_,?_,translated_action hab ha⟩
  · rw [add_sub_cancel_right,hw]
  · rw [add_sub_cancel_right,hw']
  intro t ht
  have hu : t-o ∈ Icc a b :=
    ⟨(le_sub_iff_add_le).mpr ht.1,(sub_le_iff_le_add).mpr ht.2⟩
  simpa only [mem_closedBall,dist_eq_norm,add_sub_cancel_right,sub_zero] using hs _ hu

end FPP3
