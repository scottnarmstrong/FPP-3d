module

public import FPP3.Braids.PathChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A criterion for transfer with a prescribed spatial bound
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


def GeodesicsIn (Y : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (U : Set BraidSpace) : Prop :=
  ∀ s t w, InteriorSegment Y a b z R s t w (rationalCost Y s t (w s) (w t)) →
    ∀ l ∈ Icc s t, w l ∈ U

theorem geodesicsIn_univ (Y : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ) :
    GeodesicsIn Y a b z R univ := fun _ _ _ _ _ _ => mem_univ _

theorem GeodesicsIn.mono (h : GeodesicsIn X a b z R E)
    (ha : a ≤ a') (hb : b' ≤ b) (hR : B ≤ R) (he : E ⊆ E') :
    GeodesicsIn X a' b' z B E' := by
  rintro s t w ⟨hl,hh,hu,hx,hy,hw⟩ l hi
  exact he (h s t w ⟨ha.trans hl,hh,hu.trans hb,hx.trans hR,hy.trans hR,hw⟩ l hi)

theorem RetainedSegment.change (h : RetainedSegment X Y a b z R s t w D d' e' C)
    (he : GeodesicsIn Y a b z R E) (hw : ChordReplacement Y w w' d' e') :
    PathChange a b s t E w w' := by
  have hl := hw.left (le_refl d')
  have hr := hw.right (le_refl e')
  have hh : InteriorSegment Y a b z R d' e' w'
      (rationalCost Y d' e' (w' d') (w' e')) := by
    refine ⟨h.1.1,h.1.2.1,h.1.2.2.1,?_,?_,?_⟩
    · rw [hl]; exact h.1.2.2.2.1
    · rw [hr]; exact h.1.2.2.2.2.1
    rw [hl,hr]; exact hw.2
  refine ⟨hw.left h.2.1,hw.right h.2.2.1,?_⟩
  intro l _
  by_cases hu : l ≤ d' ∨ e' ≤ l
  · exact Or.inl (hw.1 _ hu)
  push Not at hu
  exact Or.inr ⟨⟨h.1.1.trans_lt hu.1,hu.2.trans_le h.1.2.2.1⟩,
    he _ _ _ hh _ ⟨hu.1.le,hu.2.le⟩⟩

theorem CylinderAgreement.transfer (h : CylinderAgreement X Y a b z R)
    (hc : 0 ≤ M+K) (he : GeodesicsIn Y a b z R E) (hy : CylinderError Y a b z R K)
    (hl : ∀ s t w D, InteriorSegment X a b z R s t w D → kineticLink w s t-M ≤ D) :
    PassageTransfer X Y a b E (M+K) := by
  intro s t hst w D hw
  rcases h.split hst hw with hh|⟨d,e,P,hp⟩
  · exact ⟨w,PathChange.refl _ _ _ _ _ _,hh.raise (le_add_of_nonneg_right hc)⟩
  obtain ⟨w',hw',h'⟩ := hp.restore h.2.2.2.1.1 hy
  exact ⟨w',hp.change he hw',h'.raise (by linarith only [hl _ _ _ _ hp.1])⟩

theorem CylinderAgreement.error_transfer (h : CylinderAgreement X Y a b z R)
    (hM : 0 ≤ M) (he : GeodesicsIn Y a b z R E) (hx : CylinderError X a b z R M)
    (hy : CylinderError Y a b z R M) : PassageTransfer X Y a b E (M+M) := by
  refine h.transfer (add_nonneg hM hM) he hy ?_
  rintro s t w D ⟨hl,hh,hu,hx',hy',hw⟩
  exact hx.lower hl hh hu hx' hy' hw

end FPP3
