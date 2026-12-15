module

public import FPP3.Braids.DetourEnergy
public import FPP3.Braids.RestoreCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Correction estimates in a bounded cylinder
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


def CylinderError (X : RationalField) (a b : ℚ) (z : BraidSpace) (R M : ℝ) : Prop :=
  ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x y, dist x z ≤ R → dist y z ≤ R →
    |rationalError X s t x y| ≤ M

theorem CylinderError.mono (h : CylinderError X a b z R M)
    (hs : a ≤ s) (ht : t ≤ b) (hR : B ≤ R) (hM : M ≤ K) :
    CylinderError X s t z B K :=
  fun _ _ hd hde he _ _ hx hy =>
    (h _ _ (hs.trans hd) hde (he.trans ht) _ _ (hx.trans hR) (hy.trans hR)).trans hM

theorem CylinderError.gap (h : CylinderError X a b z R M)
    (h' : CylinderError Y a b z R K) :
    LocalErrorGap X Y a b (closedBall z R) (M+K) :=
  fun _ _ hd hde he _ hx _ hy =>
    add_le_add (h _ _ hd hde he _ _ hx hy) (h' _ _ hd hde he _ _ hx hy)

theorem CylinderError.upper (h : CylinderError X a b z R M)
    (hs : a ≤ s) (hst : s < t) (ht : t ≤ b) (hx : dist x z ≤ R) (hy : dist y z ≤ R) :
    rationalCost X s t x y ≤ kinetic ((t:ℝ)-s) x y + M := by
  have hh := (abs_le.mp (h s t hs hst ht _ _ hx hy)).2
  rw [rationalError] at hh
  linarith only [hh]

theorem CylinderError.lower (h : CylinderError X a b z R M)
    (hs : a ≤ s) (hst : s < t) (ht : t ≤ b)
    (hx : dist (w s) z ≤ R) (hy : dist (w t) z ≤ R)
    (hw : ActionLe X w (Icc s t) s t D) :
    kineticLink w s t - M ≤ D := by
  have hh := (abs_le.mp (h s t hs hst ht _ _ hx hy)).1
  rw [rationalError,rationalCost_apply _ hst] at hh
  rw [kineticLink]
  linarith only [hh,actionLe_link hw (left_mem_Icc.mpr hst.le) (right_mem_Icc.mpr hst.le) hst]

theorem CylinderError.shift (h : CylinderError X a b z R M)
    (hc : dist x z+B ≤ R) : CylinderError X a b x B M := by
  intro d e hd hde he p q hp hq
  refine h _ _ hd hde he p q ?_ ?_
  · linarith only [dist_triangle p x z,hc,hp]
  linarith only [dist_triangle q x z,hc,hq]

end FPP3
