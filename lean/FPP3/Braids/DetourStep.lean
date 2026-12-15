module

public import FPP3.Braids.CylinderError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A detour gives a strictly better suffix after subtracting the kinetic term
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


def DetourControl (X Y : RationalField) (o : ℚ) (H v : ℝ) : Prop :=
  8 ≤ H ∧ v ≤ 2*H ∧ GlobalEnvelope Y ∧ Y ∉ fastCheap o (3*H) v ∧
  SameSpatialActions (ball 0 (H/4))ᶜ X Y ∧ CylinderError X o (o+1) 0 (3*H) H

theorem DetourControl.inside (h : DetourControl X Y o H v)
    (hl : o ≤ a) (hab : a < b) (hu : b ≤ o+1)
    (hw : ActionLe Y w (Icc a b) a b D) (hc : TracksIn a b (3*H) w) :
    kineticLink w a b - v < D :=
  fast_lower (i:=rationalStep a b hab) h.2.2.1 h.2.2.2.1 ⟨hl,hu⟩ hc hw

theorem DetourControl.step (h : DetourControl X Y o H v)
    (hl : o ≤ a) (hab : a < b) (hu : b ≤ o+1)
    (ha : ‖w a‖ ≤ H) (hb : ‖w b‖ ≤ H/2)
    (hw : ActionLe Y w (Icc a b) a b D) (hc : ¬TracksIn a b (3*H) w) :
    ∃ e ∈ Ioo a b, ‖w e‖ ≤ H ∧ ∃ P : ℝ, ActionLe Y w (Icc e b) e b P ∧
      P - kineticLink w e b + (2*H+1) ≤ D - kineticLink w a b := by
  have hp : 0 < H := by linarith only [h.1]
  obtain ⟨d,⟨had,hdb⟩,hd,h₀⟩ := outer_cut h.2.2.1 hab hw hp ha hc
  obtain ⟨D₁,U,h₁,h',hD⟩ := actionLe_split had.le hdb.le hw
  obtain ⟨e,⟨hde,heb⟩,he,h₂⟩ := return_cut h.2.2.1 hdb h' hp hd hb
  obtain ⟨D₂,D₃,h₂',h₃,hU⟩ := actionLe_split hde.le heb.le h'
  refine ⟨e,⟨had.trans hde,heb⟩,he,D₃,h₃,?_⟩
  have h₄ := h.inside hl had (hdb.le.trans hu) h₁ h₀
  have h₅ := h.2.2.2.2.1.symm.transfer h.2.2.1 hde h₂ h₂'
  have h₆ := h.2.2.2.2.2.lower (hl.trans had.le) hde (heb.le.trans hu) (w:=w)
    (by rw [dist_zero_right]; exact h₀ d (right_mem_Icc.mpr had.le))
    (by rw [dist_zero_right]; linarith only [he,hp]) h₅
  have ht : (b:ℝ)-a ≤ 1 := by
    have hh : b ≤ a+1 := hu.trans (add_le_add_left hl _)
    have hh' : (b:ℝ) ≤ a+1 := by exact_mod_cast hh
    linarith only [hh']
  have hh := kineticLink_detour had hde heb ht hp ha (by linarith only [hp,hb]) hd
  have hn : 5*H+1 ≤ H^2 := by nlinarith only [h.1]
  linarith only [hD,hU,h₄,h₆,hh,hn,h.2.1]

end FPP3
