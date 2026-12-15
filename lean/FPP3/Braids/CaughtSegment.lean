module

public import FPP3.Braids.FreeTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sufficiently cheap path must use a fast segment inside the changed interval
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
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


def CaughtSegment (Y Z : RationalField) (a b : ℚ) (z : BraidSpace) (R J : ℝ)
    (ℓ : ℝ) (p : BraidSpace) (T : ℝ) (w : RationalTrajectory) :=
  ∃ l m D, InteriorSegment Z a b z R l m w D ∧ D ≤ kineticLink w l m-J ∧
    ∃ w', FreeNear Y ℓ p T w' ∧ w' m = w m ∧ w' b = w b

theorem LoweredBand.caught (h : LoweredBand Y Z₀ a b z R U V F J P₀)
    (hℓ : 1 ≤ ℓ) (hw : FreeNear Z₀ ℓ p₀ B w)
    (hp : 0 < J+V) (hf : F-J ≤ T)
    (hs : freeMinimum Z₀ ℓ p₀ + B + J + V ≤ freeMinimum Y ℓ p₀) :
    CaughtSegment Y Z₀ a b z R J ℓ p₀ T w := by
  obtain ⟨hy,hz,hc,_,he,hm,_⟩ := h
  have hh := (freeNear_iff_action hz.1.1 hz.2 hℓ).mp hw
  rcases hc.symm.split zero_le_one hh with h'|⟨l,m,D,hd⟩
  · have hh' := freeMinimum_le_action hy.2 hℓ p₀ h'
    linarith only [hh',hs,hp]
  obtain ⟨w',hr,hu⟩ := hd.restore hy.1.1 he
  have h₀ : initialPrice ℓ p₀ w' = initialPrice ℓ p₀ w := by
    rw [initialPrice,initialPrice,hr.left hd.2.1]
  have h₁ := freeMinimum_le_action hy.2 hℓ p₀ hu
  rw [h₀] at h₁
  refine ⟨l,m,D,hd.1,by linarith only [h₁,hs],w',freeNear_of_action hy.2 hℓ (hu.raise ?_),
    hr.right le_rfl,hr.right hd.1.2.2.1⟩
  rw [h₀]
  linarith only [hf,hs,hm.1 _ _ _ _ hd.1]

theorem MeetingLayer.caught_meet (h : MeetingLayer Z₀ a b z R F J)
    (hw : CaughtSegment Y Z₀ a b z R J ℓ p₀ T w)
    (hw' : CaughtSegment Y Z₀ a b z R J ℓ q₀ T w') (ha : 0 ≤ a) :
    ¬Disjoint (trackGraph 0 b w) (trackGraph 0 b w') := by
  obtain ⟨l,m,D,hd,hD,_⟩ := hw
  obtain ⟨l',m',D',hd',hD',_⟩ := hw'
  obtain ⟨p,hp,hp'⟩ := h.2 _ _ _ _ hd hD _ _ _ _ hd' hD'
  exact fun hh => disjoint_left.mp hh
    (trackGraph_mono (ha.trans hd.1) hd.2.2.1 w hp)
    (trackGraph_mono (ha.trans hd'.1) hd'.2.2.1 w' hp')

end FPP3
