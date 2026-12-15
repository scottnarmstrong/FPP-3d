module

public import FPP3.Braids.SiteVisit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The incoming interval in the coordinates of the coarse mark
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
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}


theorem mark_incoming (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1) (W : ℝ) (z : BraidSpace)
    (hy : centerValid r (markCenter r W t z)) (hs : s ∈ Icc (-2:ℚ) 0) :
    worldTime r t s ∈ Icc (markStart r (markCenter r W t z))
      (markStop r (markCenter r W t z)) := by
  obtain ⟨hl,hu⟩ := markCenter_time hr W t z
  rw [markStart_eq hy,markStop,worldTime]
  have hi := mul_le_mul_of_nonneg_left hs.1 hr.le
  have hj := mul_le_mul_of_nonneg_left hs.2 hr.le
  exact ⟨by linarith only [hl,hr,hi],le_min (by linarith only [ht.2,hj])
    (by linarith only [hu,hr,hj])⟩

theorem localTrack_at_dist (hW : 0 < W)
    (w v : RationalTrajectory) (z : BraidSpace) (t s : ℚ) :
    W * dist (localTrack W r t z w s) (localTrack W r t z v s) =
      dist (w (worldTime r t s)) (v (worldTime r t s)) := by
  rw [← worldPoint_dist hW z,localTrack,localTrack,worldPoint_local hW,worldPoint_local hW]

theorem testTrack_close (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hh : ∀ l ∈ Icc (testStart r y₀) (testStop r y₀),
      dist (testTrack ν r y₀ w l) (testTrack ν r y₀ w' l) < δ)
    (hs : worldTime r t s ∈ Icc (markStart r y₀) (markStop r y₀)) (z : BraidSpace) :
    dist (localTrack (localWidth ν r) r t z w s) (localTrack (localWidth ν r) r t z w' s) < δ := by
  have he := mul_lt_mul_of_pos_left (hh _ (localTime_mem hr (centerTime r y₀) hs)) hW
  rw [testTrack,localTrack_pair_dist hr hW] at he
  rwa [← mul_lt_mul_iff_right₀ hW,localTrack_at_dist hW]

theorem testTrack_contact (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hh : MeetsEvery (testStart r y₀) (testStop r y₀) (1/5)
      (testTrack ν r y₀ w) (testTrack ν r y₀ w'))
    (ha : markStart r y₀ ≤ worldTime r t (-2/5))
    (hb : worldTime r t (-1/5) ≤ markStop r y₀) :
    ¬Disjoint (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) w)
      (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) w') := by
  have he : (1:ℝ)/5 ≤ (localTime r (centerTime r y₀) (worldTime r t (-1/5)):ℝ)-
      (localTime r (centerTime r y₀) (worldTime r t (-2/5)):ℝ) := by
    rw [localTime_pair_sub _ _ t,localTime_world hr,localTime_world hr]
    norm_num
  have hu := (localTime_strict hr (centerTime r y₀)).monotone
  intro hd
  refine hh _ _ (hu ha) (hu hb) he (disjoint_left.mpr ?_)
  intro p hp hp'
  exact disjoint_left.mp hd (localTrack_graph hr hW (centerTime r y₀) (testPoint ν r y₀) _ _ _ hp)
    (localTrack_graph hr hW (centerTime r y₀) (testPoint ν r y₀) _ _ _ hp')

end FPP3
