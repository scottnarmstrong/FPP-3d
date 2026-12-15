module

public import FPP3.Braids.MarkError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action lower bound and contact on a forced time band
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


def InteriorSegment (X : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (s t : ℚ) (w : RationalTrajectory) (D : ℝ) : Prop :=
  a ≤ s ∧ s < t ∧ t ≤ b ∧ dist (w s) z ≤ R ∧ dist (w t) z ≤ R ∧
  ActionLe X w (Icc s t) s t D

def MeetingLayer (X : RationalField) (a b : ℚ) (z : BraidSpace) (R M K : ℝ) : Prop :=
  (∀ s t w D, InteriorSegment X a b z R s t w D → kineticLink w s t - M ≤ D) ∧
  (∀ s t w D, InteriorSegment X a b z R s t w D → D ≤ kineticLink w s t - K →
    ∀ s' t' w' D', InteriorSegment X a b z R s' t' w' D' → D' ≤ kineticLink w' s' t' - K →
      (trackGraph s t w ∩ trackGraph s' t' w').Nonempty)

theorem DetourControl.fast (h : DetourControl X Y o H v)
    (hk : 0 ≤ K) (hw : InteriorSegment Y o (o+1) 0 (H/2) a b w D)
    (hD : D ≤ kineticLink w a b - K) :
    FastTrack Y (rationalStep a b hw.2.1) (3*H) K w := by
  obtain ⟨hl,hab,hu,ha,hb,h'⟩ := hw
  rw [dist_zero_right] at ha hb
  exact ⟨h.confined (a:=a) (b:=b) hl hab hu (by linarith only [ha,h.1]) hb h'
    (by linarith only [hD,hk]),h'.raise hD⟩

theorem DetourControl.layer (h : DetourControl X Y o H v)
    (hk : 0 ≤ K) (hm : FastMeeting Y o (3*H) K) :
    MeetingLayer Y o (o+1) 0 (H/2) v K := by
  constructor
  · rintro a b w D ⟨hl,hab,hu,ha,hb,h'⟩
    rw [dist_zero_right] at ha hb
    exact (h.lower hl hab hu (by linarith only [ha,h.1]) hb h').le
  intro a b w D hw hd a' b' w' D' hw' hd'
  exact hm (rationalStep a b hw.2.1) ⟨hw.1,hw.2.2.1⟩
    (rationalStep a' b' hw'.2.1) ⟨hw'.1,hw'.2.2.1⟩ w w'
    (h.fast hk hw hd) (h.fast hk hw' hd')

end FPP3
