module

public import FPP3.Braids.UnchangedBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Only the chord between the visits needs to change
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


def CylinderAgreement (X Y : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ) : Prop :=
  a < b ∧ 0 < R ∧ RegularField X ∧ RegularField Y ∧ SameTimeExterior a b X Y ∧
  SameSpatialActions (ball z (R/2))ᶜ X Y

theorem CylinderAgreement.symm (h : CylinderAgreement X Y a b z R) :
    CylinderAgreement Y X a b z R :=
  ⟨h.1,h.2.1,h.2.2.2.1,h.2.2.1,h.2.2.2.2.1.symm,h.2.2.2.2.2.symm⟩

def RetainedSegment (X Y : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (s t : ℚ) (w : RationalTrajectory) (D : ℝ) (l m : ℚ) (P : ℝ) : Prop :=
  InteriorSegment X a b z R l m w P ∧ s ≤ l ∧ m ≤ t ∧
  ∃ D₁ D₂ : ℝ, ActionLe Y w (Icc s l) s l D₁ ∧ ActionLe Y w (Icc m t) m t D₂ ∧ D₁+P+D₂ ≤ D

theorem CylinderAgreement.split (h : CylinderAgreement X Y a b z R)
    (hst : s ≤ t) (hw : ActionLe X w (Icc s t) s t D) :
    ActionLe Y w (Icc s t) s t D ∨ ∃ l m P, RetainedSegment X Y a b z R s t w D l m P := by
  obtain ⟨hab,hR,hX,hY,ht,hs⟩ := h
  rcases hst.eq_or_lt with rfl|hst
  · exact Or.inl (actionLe_self_transfer _ hw)
  by_cases hh : t ≤ a ∨ b ≤ s
  · exact Or.inl (ht.action hst.le hh hw)
  push Not at hh
  have h₁ : max a s < min b t := max_lt (lt_min hab hh.1) (lt_min hh.2 hst)
  have hl := le_max_right a s
  have hu := min_le_right b t
  obtain ⟨P,hP,hp⟩ := (actionLe_interval_iff hst.le).mp hw
  have he := hp.segment hl hu
  by_cases hv : (visits (ball z (R/2)) w (max a s) (min b t)).Nonempty
  · have hh' : ∀ x ∈ ball z (R/2), closedBall x (R/2) ⊆ closedBall z R := by
      intro x hx y hy
      rw [mem_ball] at hx
      rw [mem_closedBall] at hy ⊢
      linarith only [hx,hy,dist_triangle y x z]
    obtain ⟨l,m,ha,hlm,hb,hx,hy,h₃,h₄⟩ :=
      enclosing_cuts hX.2.1 h₁ he hv (half_pos hR) hh'
    have h₅ := hl.trans ha
    have h₆ := hb.trans hu
    have h₇ := hlm.le.trans h₆
    have h₈ := h₅.trans hlm.le
    refine Or.inr ⟨l,m,P m-P l,⟨(le_max_left _ _).trans ha,hlm,hb.trans (min_le_left _ _),
      hx,hy,hp.segment h₅ h₆⟩,h₅,h₆,P l-P s,P t-P m,?_,?_,by linarith only [hP]⟩
    · exact unchanged_prefix hY.1 ht hp ha h₇
        (hs.transfer_piece hX.2.1 ha h₃ (hp.segment hl h₇))
    exact unchanged_suffix hY.1 ht hp h₈ hb
      (hs.transfer_piece hX.2.1 hb h₄ (hp.segment h₈ hu))
  have h₃ := hs.transfer hX.2.1 h₁ (fun i hi hx => hv ⟨i,hi,hx⟩) he
  have h₄ := unchanged_prefix hY.1 ht hp h₁.le hu h₃
  have h₅ := unchanged_suffix hY.1 ht hp (hl.trans h₁.le) le_rfl
    (actionLe_self_transfer _ (hp.segment (hl.trans h₁.le) hu))
  exact Or.inl (actionLe_join hY.1 (hl.trans h₁.le) hu h₄ h₅ (by linarith only [hP]))

end FPP3
