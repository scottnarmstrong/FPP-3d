module

public import FPP3.Braids.WorldLayer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Actions away from the changed time interval
-/

public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}


theorem SameTimeExterior.symm (h : SameTimeExterior u v X Y) : SameTimeExterior u v Y X :=
  fun i hi => (h i hi).symm

theorem SameTimeExterior.action (h : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (hst : s ≤ t) (hd : t ≤ a ∨ b ≤ s) (hw : ActionLe X w (Icc s t) s t D) :
    ActionLe Y w (Icc s t) s t D := by
  obtain ⟨P,hP,hp⟩ := (actionLe_interval_iff hst).mp hw
  refine actionLe_of_budget ⟨P,hP,?_⟩
  intro l hl m hm hlm
  have he := h (rationalStep l m hlm) (by
    change Disjoint (Ioo (a:ℝ) (b:ℝ)) (Ioo (l:ℝ) (m:ℝ))
    rw [disjoint_left]
    intro i hi hj
    rcases hd with hd|hd
    · exact hi.1.not_ge (hj.2.le.trans (by exact_mod_cast hm.2.trans hd))
    exact hi.2.not_ge ((show (b:ℝ) ≤ l by exact_mod_cast hd.trans hl.1).trans hj.1.le))
  rw [BudgetStep,← he]
  exact hp _ hl _ hm hlm

theorem FitsBudget.segment (h : FitsBudget X (fun i => (w i,P i)) (Icc s t))
    (ha : s ≤ a) (hb : b ≤ t) : ActionLe X w (Icc a b) a b (P b-P a) :=
  actionLe_of_budget ⟨P,le_rfl,fitsBudget_mono h (Icc_subset_Icc ha hb)⟩

theorem unchanged_prefix (hy : RationalComposes Y)
    (ht : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (hp : FitsBudget X (fun i => (w i,P i)) (Icc s t))
    (hl : max a s ≤ d') (hu : d' ≤ t)
    (hs : ActionLe Y w (Icc (max a s) d') (max a s) d' (P d'-P (max a s))) :
    ActionLe Y w (Icc s d') s d' (P d'-P s) := by
  have hm := le_max_right a s
  refine actionLe_join (D₁:=P (max a s)-P s) hy hm hl ?_ hs (by linarith)
  rcases le_total a s with he|he
  · rw [max_eq_right he]
    exact actionLe_self_transfer _ (hp.segment le_rfl (hm.trans (hl.trans hu)))
  exact ht.action hm (Or.inl (max_le le_rfl he)) (hp.segment le_rfl (hl.trans hu))

theorem unchanged_suffix (hy : RationalComposes Y)
    (ht : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (hp : FitsBudget X (fun i => (w i,P i)) (Icc s t))
    (hl : s ≤ e') (hu : e' ≤ min b t)
    (hs : ActionLe Y w (Icc e' (min b t)) e' (min b t) (P (min b t)-P e')) :
    ActionLe Y w (Icc e' t) e' t (P t-P e') := by
  have hm := min_le_right b t
  refine actionLe_join (D₂:=P t-P (min b t)) hy hu hm hs ?_ (by linarith)
  rcases le_total b t with he|he
  · exact ht.action hm (Or.inr (le_min le_rfl he)) (hp.segment (hl.trans hu) le_rfl)
  rw [min_eq_right he]
  exact actionLe_self_transfer _ (hp.segment (hl.trans (hu.trans hm)) le_rfl)

end FPP3
