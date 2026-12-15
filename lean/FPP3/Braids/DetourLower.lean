module

public import FPP3.Braids.DetourStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A global envelope rules out indefinitely improving suffixes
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


theorem GlobalEnvelope.cylinder (h : GlobalEnvelope X) (a b : ℚ) (H : ℝ) :
    ∃ M, CylinderError X a b 0 H M := by
  obtain ⟨K,hK,hl⟩ := h a b
  refine ⟨K*(1+H+H),?_⟩
  intro s t hs hst ht x y hx hy
  rw [dist_zero_right] at hx hy
  exact (hl _ _ hs hst ht x y).trans
    (mul_le_mul_of_nonneg_left (add_le_add (add_le_add_right hx _) hy) hK)

theorem DetourControl.lower (h : DetourControl X Y o H v)
    (hl : o ≤ a) (hab : a < b) (hu : b ≤ o+1)
    (ha : ‖w a‖ ≤ H) (hb : ‖w b‖ ≤ H/2)
    (hw : ActionLe Y w (Icc a b) a b D) : kineticLink w a b - v < D := by
  by_contra! h'
  have hp : 0 < H := by linarith only [h.1]
  have hh (n : ℕ) : ∃ e ∈ Ico a b, ‖w e‖ ≤ H ∧ ∃ P : ℝ,
      ActionLe Y w (Icc e b) e b P ∧ P + n ≤ kineticLink w e b - v := by
    induction n with
    | zero => exact ⟨a,⟨le_rfl,hab⟩,ha,D,hw,by simpa only [Nat.cast_zero,add_zero]⟩
    | succ n ih =>
      obtain ⟨d,⟨had,hdb⟩,hd,P,hP,hp'⟩ := ih
      have hc : ¬TracksIn d b (3*H) w := fun he => by
        linarith only [h.inside (hl.trans had) hdb hu hP he,hp',Nat.cast_nonneg (α:=ℝ) n]
      obtain ⟨e,⟨hde,heb⟩,he,U,hU,hh⟩ :=
        h.step (hl.trans had) hdb hu hd hb hP hc
      refine ⟨e,⟨had.trans hde.le,heb⟩,he,U,hU,?_⟩
      rw [Nat.cast_succ]
      linarith only [hh,hp',hp]
  obtain ⟨M,hM⟩ := h.2.2.1.cylinder a b H
  obtain ⟨n,hn⟩ := exists_nat_gt (M-v)
  obtain ⟨e,he,he',P,hP,hP'⟩ := hh n
  have hh' := hM.lower he.1 he.2 le_rfl (w:=w) (by rwa [dist_zero_right])
    (by rw [dist_zero_right]; linarith only [hb,hp]) hP
  linarith only [hP',hh',hn]

theorem DetourControl.confined (h : DetourControl X Y o H v)
    (hl : o ≤ a) (hab : a < b) (hu : b ≤ o+1)
    (ha : ‖w a‖ ≤ H) (hb : ‖w b‖ ≤ H/2)
    (hw : ActionLe Y w (Icc a b) a b D) (hD : D ≤ kineticLink w a b) :
    TracksIn a b (3*H) w := by
  by_contra hc
  obtain ⟨e,he,he',P,hP,hP'⟩ := h.step hl hab hu ha hb hw hc
  have hh := h.lower (hl.trans he.1.le) he.2 hu he' hb hP
  linarith only [hh,hD,hP',h.2.1]

end FPP3
