module

public import FPP3.Braids.UsableMass
public import FPP3.Braids.ActiveWindow
public import FPP3.Braids.LocalSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing the origin of the normalized trajectory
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


theorem localTime_pair_sub (r t t₁ a b : ℚ) :
    (localTime r t b:ℝ)-(localTime r t a:ℝ) =
      (localTime r t₁ b:ℝ)-(localTime r t₁ a:ℝ) := by
  rw [← Rat.cast_sub,← Rat.cast_sub,localTime_sub,localTime_sub]

theorem localTrack_pair_dist (hr : 0 < r) (hW : 0 < W) (t : ℚ)
    (z : BraidSpace) (w v : RationalTrajectory) (s l : ℚ) :
    W * dist (localTrack W r t z w (localTime r t s))
        (localTrack W r t z v (localTime r t l)) = dist (w s) (v l) := by
  rw [localTrack_at hr,localTrack_at hr,← worldPoint_dist hW z,
    worldPoint_local hW,worldPoint_local hW]

theorem TrackHolder.recenter (hr : 0 < r) (hW : 0 < W)
    (h : TrackHolder (localTime r t₁ a) (localTime r t₁ b) Λ
      (localTrack W r t₁ z₁ w)) (t₂ : ℚ) (z₂ : BraidSpace) :
    TrackHolder (localTime r t₂ a) (localTime r t₂ b) Λ (localTrack W r t₂ z₂ w) := by
  intro l hl m hm
  let i := worldTime r t₂ l
  let j := worldTime r t₂ m
  have hi : i ∈ Icc a b := worldTime_mem hr hl
  have hj : j ∈ Icc a b := worldTime_mem hr hm
  have hp := mul_le_mul_of_nonneg_left (h _ (localTime_mem hr t₁ hi)
    _ (localTime_mem hr t₁ hj)) hW.le
  rw [localTrack_pair_dist hr hW,localTime_pair_sub r t₁ t₂,
    ← localTrack_pair_dist hr hW t₂ z₂,show localTime r t₂ i = l from localTime_world hr _ _,
    show localTime r t₂ j = m from localTime_world hr _ _] at hp
  exact le_of_mul_le_mul_left hp hW

theorem TracksIn.recenter (hr : 0 < r) (hW : 0 < W)
    (h : TracksIn (localTime r t₁ a) (localTime r t₁ b) R
      (localTrack W r t₁ z₁ w)) (t₂ : ℚ) (hz : dist z₁ z₂ ≤ W) :
    TracksIn (localTime r t₂ a) (localTime r t₂ b) (R+1) (localTrack W r t₂ z₂ w) := by
  intro l hl
  have he := h _ (localTime_mem hr t₁ (worldTime_mem hr hl))
  rw [localTrack_at hr,localPoint_norm hW,div_le_iff₀ hW] at he
  rw [localTrack,localPoint_norm hW,div_le_iff₀ hW,add_mul,one_mul]
  exact (dist_triangle _ _ _).trans (add_le_add he hz)

end FPP3
