module

public import FPP3.Braids.RetainedSegmentCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering meetings and proximity after a short replacement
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


theorem PathChange.retained_meetings (h : PathChange a b s t U w w')
    (h' : PathChange a b s t U v₁ v₂)
    (hb : (b:ℝ)-a ≤ 1/20) (hm : MeetsEvery s t (1/20) w' v₂) :
    MeetsEvery s t (1/5) w v₁ := by
  intro l o hl ho hu hd
  have he : (1:ℝ)/20 ≤ ((min o a:ℚ):ℝ)-l ∨ (1:ℝ)/20 ≤ (o:ℝ)-(max l b:ℚ) := by
    rcases le_total o a with h₀|h₀
    · left
      rw [min_eq_left h₀]
      linarith only [hu]
    rw [min_eq_right h₀]
    rcases le_total b l with h₁|h₁
    · right
      rw [max_eq_left h₁]
      linarith only [hu]
    rw [max_eq_right h₁]
    by_contra! h₂
    linarith only [hu,hb,h₂.1,h₂.2]
  rcases he with he|he
  · have hs := (min_le_left o a).trans ho
    have hh := Icc_subset_Icc hl hs
    have hw : (Icc l (min o a)).EqOn w' w :=
      fun _ hi => h.outside (hh hi) (.inl (hi.2.trans (min_le_right _ _)))
    have hv : (Icc l (min o a)).EqOn v₂ v₁ :=
      fun _ hi => h'.outside (hh hi) (.inl (hi.2.trans (min_le_right _ _)))
    apply hm _ _ hl hs he
    rw [trackGraph_eqOn hw,trackGraph_eqOn hv]
    exact hd.mono (trackGraph_mono le_rfl (min_le_left _ _) _)
      (trackGraph_mono le_rfl (min_le_left _ _) _)
  have hs := hl.trans (le_max_left l b)
  have hh := Icc_subset_Icc hs ho
  have hw : (Icc (max l b) o).EqOn w' w :=
    fun _ hi => h.outside (hh hi) (.inr ((le_max_right _ _).trans hi.1))
  have hv : (Icc (max l b) o).EqOn v₂ v₁ :=
    fun _ hi => h'.outside (hh hi) (.inr ((le_max_right _ _).trans hi.1))
  apply hm _ _ hs ho he
  rw [trackGraph_eqOn hw,trackGraph_eqOn hv]
  exact hd.mono (trackGraph_mono (le_max_left _ _) le_rfl _)
    (trackGraph_mono (le_max_left _ _) le_rfl _)

theorem PathChange.retained_close (h : PathChange a b s t U w w')
    (h' : PathChange a b s t U v₁ v₂)
    (hw : TrackHolder s t Λ w) (hv : TrackHolder s t Λ v₁)
    (hΛ : 0 ≤ Λ) (ha : s ≤ a) (hb : (b:ℝ)-a ≤ T) (hT : 2*Λ*√T ≤ δ/2)
    (hm : ∀ l ∈ Icc s t, dist (w' l) (v₂ l) < δ/2) :
    ∀ l ∈ Icc s t, dist (w l) (v₁ l) < δ := by
  intro l hl
  obtain ⟨l',hl',he⟩ := h.retained h' hw hv hΛ ha hb hl
  linarith only [he,hT,hm l' hl']

end FPP3
