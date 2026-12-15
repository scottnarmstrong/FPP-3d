module

public import FPP3.Braids.ChordReplacement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A comparison of all paths that records where they may change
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


def PathChange (a b s t : ℚ) (U : Set BraidSpace) (w w' : RationalTrajectory) :=
  w' s = w s ∧ w' t = w t ∧
  ∀ l ∈ Icc s t, w' l = w l ∨ (l ∈ Ioo a b ∧ w' l ∈ U)

theorem PathChange.refl (a b s t : ℚ) (U : Set BraidSpace) (w : RationalTrajectory) :
    PathChange a b s t U w w := ⟨rfl,rfl,fun _ _ => Or.inl rfl⟩

theorem PathChange.trans (h : PathChange a b s t E w w₁)
    (h' : PathChange a b s t E w₁ w₂) : PathChange a b s t E w w₂ := by
  refine ⟨h'.1.trans h.1,h'.2.1.trans h.2.1,?_⟩
  intro l hl
  rcases h'.2.2 _ hl with he|he
  · rw [he]
    exact h.2.2 l hl
  exact Or.inr he

theorem PathChange.mono (h : PathChange a b s t E w w')
    (ha : a' ≤ a) (hb : b ≤ b') (he : E ⊆ E') :
    PathChange a' b' s t E' w w' :=
  ⟨h.1,h.2.1,fun i hi => (h.2.2 i hi).imp_right fun hh =>
    ⟨Ioo_subset_Ioo ha hb hh.1,he hh.2⟩⟩

theorem PathChange.outside (h : PathChange a b s t E w w')
    (hl : l ∈ Icc s t) (hd : l ≤ a ∨ b ≤ l) : w' l = w l := by
  refine (h.2.2 _ hl).resolve_right ?_
  rintro ⟨⟨hl,hu⟩,_⟩
  exact hd.elim hl.not_ge hu.not_ge

def PassageTransfer (X Y : RationalField) (a b : ℚ) (U : Set BraidSpace) (C : ℝ) :=
  ∀ s t : ℚ, s ≤ t → ∀ w D, ActionLe X w (Icc s t) s t D →
    ∃ w', PathChange a b s t U w w' ∧ ActionLe Y w' (Icc s t) s t (D+C)

theorem PassageTransfer.mono (h : PassageTransfer X Y a b E C)
    (ha : a' ≤ a) (hb : b ≤ b') (he : E ⊆ E') (hc : C ≤ K) :
    PassageTransfer X Y a' b' E' K := by
  intro s t hst w D hw
  obtain ⟨w',hh,h'⟩ := h _ _ hst _ _ hw
  exact ⟨w',hh.mono ha hb he,h'.raise (add_le_add_right hc _)⟩

theorem PassageTransfer.trans (h : PassageTransfer X Y a b E C)
    (h' : PassageTransfer Y Z₀ a b E K) : PassageTransfer X Z₀ a b E (C+K) := by
  intro s t hst w D hw
  obtain ⟨w₁,h₁,h₁'⟩ := h _ _ hst _ _ hw
  obtain ⟨w₂,h₂,h₂'⟩ := h' _ _ hst _ _ h₁'
  exact ⟨w₂,h₁.trans h₂,by rwa [← add_assoc]⟩

theorem FieldLe.passageTransfer (h : FieldLe Y X) (a b : ℚ) (E : Set BraidSpace) :
    PassageTransfer X Y a b E 0 := by
  intro s t _ w D hw
  exact ⟨w,PathChange.refl _ _ _ _ _ _,by rw [add_zero]; exact h.action hw⟩

end FPP3
