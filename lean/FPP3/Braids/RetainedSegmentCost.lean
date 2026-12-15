module

public import FPP3.Braids.LocalNearPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Segment costs and the region changed inside a test window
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


theorem PassageTransfer.segment_bound (h : PassageTransfer X Y a b U C) (hy : TypicalField Y)
    (hℓ : 1 ≤ ℓ) (hw' : FreeNear Y ℓ p₀ V w') (he : PathChange a b 0 1 U w w')
    (hs : 0 ≤ s) (hst : s < t) (ht : t ≤ 1) (ha : s ≤ a) (hb : b ≤ t)
    (hw : ActionLe X w (Icc s t) s t K) :
    ActionLe Y w' (Icc s t) s t (K+C+V) := by
  obtain ⟨z,hz,hz'⟩ := h _ _ hst.le _ _ hw
  refine (hw'.chord hy.1 hy.2 hℓ _ _ hs hst ht).raise ?_
  rw [he.outside ⟨hs,hst.le.trans ht⟩ (.inl ha),
    he.outside ⟨hs.trans hst.le,ht⟩ (.inr hb),rationalCost_apply _ hst]
  exact add_le_add_left ((rational_action_min hy.1.1 hst _ _ _).mpr ⟨z,hz.1,hz.2.1,hz'⟩) _

theorem PathChange.on_test (h : PathChange a b 0 1 U w w') (hr : 0 < r)
    (ha : markStart r y₀ ≤ a) (hb : b ≤ markStop r y₀)
    (hy : centerValid r y₀)
    (hU : ∀ x ∈ U, ‖localPoint (localWidth ν r) (testPoint ν r y₀) x‖ ≤ R) :
    PathChange (localTime r (centerTime r y₀) a) (localTime r (centerTime r y₀) b)
      (testStart r y₀) (testStop r y₀) (closedBall 0 R)
      (testTrack ν r y₀ w) (testTrack ν r y₀ w') := by
  have hh : Icc (markStart r y₀) (markStop r y₀) ⊆ Icc (0:ℚ) 1 :=
    Icc_subset_Icc (le_max_left _ _) (min_le_left _ _)
  have he := mark_order hr hy
  have hs := h.outside (hh (left_mem_Icc.mpr he.le)) (.inl ha)
  have ht := h.outside (hh (right_mem_Icc.mpr he.le)) (.inr hb)
  refine ⟨?_,?_,?_⟩
  · rw [testTrack,testStart,localTrack_at hr,localTrack_at hr,hs]
  · rw [testTrack,testStop,localTrack_at hr,localTrack_at hr,ht]
  intro l hl
  have hl' : worldTime r (centerTime r y₀) l ∈ Icc (markStart r y₀) (markStop r y₀) :=
    worldTime_mem hr hl
  rcases h.2.2 _ (hh hl') with hg|⟨hg,hi⟩
  · exact .inl (congrArg (localPoint _ _) hg)
  have hf := (localTime_strict hr (centerTime r y₀)).mapsTo_Ioo hg
  rw [localTime_world hr] at hf
  exact .inr ⟨hf,mem_closedBall.mpr (by rw [dist_zero_right]; exact hU _ hi)⟩

end FPP3
