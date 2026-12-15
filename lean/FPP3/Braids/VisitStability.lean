module

public import FPP3.Braids.SiteFrame
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform confinement and meetings for near minimizers with bounded visits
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
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}


def VisitsStable (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (r t : ℚ) (z : BraidSpace) (H τ δ : ℝ) :=
  ∀ w v, SiteVisit ν X ℓ p r t z H τ w → SiteVisit ν X ℓ p r t z H τ v →
    (∀ s ∈ Icc (-2:ℚ) 0,
      dist (localTrack (localWidth ν r) r t z w s) (localTrack (localWidth ν r) r t z v s) < δ) ∧
    ¬Disjoint (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) w)
      (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) v)

theorem CoarseStable.visits
    (h : CoarseStable ν X ℓ p₀ (visitBound L₀ H+1) (visitAction L₀ H) (visitModulus L₀ H)
      τ₀ δ r (markCenter r (localWidth ν r) t z))
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hν : MomentLimit ν) (hr : 0 < r)
    (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hc : LocalCorrection (localField ν hr t z X) r L₀)
    (hL : 0 ≤ L₀) (hH : 1 ≤ H) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (hy : centerValid r (markCenter r (localWidth ν r) t z)) :
    VisitsStable ν X ℓ p₀ r t z H (min 1 τ₀) δ := by
  intro w v hw hv'
  obtain ⟨hl,hm⟩ := h _ _ (hw.coarse hx hℓ hν hr hr' ht hc hL hH hv hy)
    (hv'.coarse hx hℓ hν hr hr' ht hc hL hH hv hy)
  have hW := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) hr'
  have he := fun {s} (hs : s ∈ Icc (-2:ℚ) 0) => mark_incoming hr ht _ _ hy hs
  exact ⟨fun _ hs => testTrack_close hr hW hl (he hs) _,
    testTrack_contact hr hW hm (he (s := -2/5) (by norm_num)).1 (he (s := -1/5) (by norm_num)).2⟩

end FPP3
