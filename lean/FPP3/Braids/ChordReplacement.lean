module

public import FPP3.Braids.RetainedSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Replacing a segment by a minimizing chord with an explicit price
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}


def ChordReplacement (Y : RationalField) (w w' : RationalTrajectory) (a b : ℚ) : Prop :=
  (∀ t, t ≤ a ∨ b ≤ t → w' t = w t) ∧
  ActionLe Y w' (Icc a b) a b (rationalCost Y a b (w a) (w b))

theorem replace_chord (hy : RationalComposes Y) (ha : s ≤ a) (hab : a < b) (hb : b ≤ t)
    (hl : ActionLe Y w (Icc s a) s a D₁) (hr : ActionLe Y w (Icc b t) b t D₂)
    (hd : D₁+rationalCost Y a b (w a) (w b)+D₂ ≤ D) :
    ∃ w', ChordReplacement Y w w' a b ∧ ActionLe Y w' (Icc s t) s t D := by
  obtain ⟨f,hf,hg,hw⟩ :=
    (rational_action_min hy hab (w a) (w b) (rationalCost Y a b (w a) (w b))).mp
      (rationalCost_apply _ hab _ _).symm.le
  let g := pathSplice a w f
  have he : g b = w b := (pathSplice_right hf.symm hab.le).trans hg
  refine ⟨pathSplice b g w,⟨?_,?_⟩,?_⟩
  · intro l hh
    rcases hh with hh|hh
    · exact (pathSplice_left _ _ _ (hh.trans hab.le)).trans (pathSplice_left _ _ _ hh)
    exact pathSplice_right he hh
  · refine actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le)
      hw ?_
    intro l hh
    exact (pathSplice_right hf.symm hh.1).symm.trans (pathSplice_left _ _ _ hh.2).symm
  exact actionLe_splice hy (ha.trans hab.le) hb he
    (actionLe_splice hy ha hab.le hf.symm hl hw le_rfl) hr hd

theorem RetainedSegment.restore (h : RetainedSegment X Y a b z R s t w D d' e' C)
    (hy : RationalComposes Y) (hY : CylinderError Y a b z R M) :
    ∃ w', ChordReplacement Y w w' d' e' ∧
      ActionLe Y w' (Icc s t) s t (D-C+kineticLink w d' e'+M) := by
  obtain ⟨⟨hl,hd,hu,hx,hy',_⟩,hs,ht,D₁,D₂,h₁,h₂,hD⟩ := h
  have hh := hY.upper hl hd hu hx hy'
  refine replace_chord hy hs hd ht h₁ h₂ ?_
  rw [kineticLink]
  linarith only [hh,hD]

theorem ChordReplacement.left (h : ChordReplacement Y w w' a b) (hs : s ≤ a) :
    w' s = w s := h.1 _ (Or.inl hs)

theorem ChordReplacement.right (h : ChordReplacement Y w w' a b) (ht : b ≤ t) :
    w' t = w t := h.1 _ (Or.inr ht)

end FPP3
