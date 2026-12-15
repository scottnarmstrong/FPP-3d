module

public import FPP3.Braids.RecenterTracks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All near paths with a bounded visit satisfy the coarse bounds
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


def SiteVisit (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (r t : ℚ) (z : BraidSpace) (H τ : ℝ)
    (w : RationalTrajectory) :=
  FreeNear X ℓ p (τ * localGauge ν r) w ∧
  ∃ s ∈ Icc (-2:ℚ) 0, worldTime r t s ∈ Icc (0:ℚ) 1 ∧
    ‖localTrack (localWidth ν r) r t z w s‖ ≤ H

noncomputable def visitBound (L H : ℝ) := visitRadius L 1 H 2 13
noncomputable def visitAction (L H : ℝ) := localActionRadius L 1 13 (visitBound L H)
noncomputable def visitModulus (L H : ℝ) := localModulus L 1 13 (visitBound L H)

theorem visitBound_one (L : ℝ) (hH : 1 ≤ H) : 1 ≤ visitBound L H :=
  visitRadius_one _ _ hH (by norm_num) (by norm_num)

theorem visitModulus_nonneg (L H : ℝ) : 0 ≤ visitModulus L H := sqrt_nonneg _

theorem SiteVisit.coarse (h : SiteVisit ν X ℓ p₀ r t z H (min 1 τ₀) w)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hν : MomentLimit ν) (hr : 0 < r)
    (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hc : LocalCorrection (localField ν hr t z X) r L₀)
    (hL : 0 ≤ L₀) (hH : 1 ≤ H) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (hy : centerValid r (markCenter r (localWidth ν r) t z)) :
    CoarsePath ν X ℓ p₀ (visitBound L₀ H+1) (visitAction L₀ H) (visitModulus L₀ H)
      τ₀ r (markCenter r (localWidth ν r) t z) w := by
  obtain ⟨hw,s,hs,hs',hh⟩ := h
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hg := (hx.1.in_local hν hr hr' t z).2.1
  let y := markCenter r (localWidth ν r) t z
  let a := markStart r y
  let b := markStop r y
  have hh' : |(localTime r t (worldTime r t s):ℝ)| ≤ 2 := by
    rw [localTime_world hr]
    exact abs_le.mpr ⟨by exact_mod_cast hs.1,by exact_mod_cast
      (show s ≤ 2 by linarith only [hs.2])⟩
  have hm : 1 ≤ (localTime r t b:ℝ) - (localTime r t a:ℝ) := by
    rw [localTime_pair_sub _ _ (centerTime r y)]
    exact (by norm_num : (1:ℝ) ≤ 12).trans (test_duration hr hy).1
  rw [localTrack,localPoint_norm hW,div_le_iff₀ hW] at hh
  have hu := (localTime_strict hr t).monotone
  obtain ⟨hw₁,hw₂,ha⟩ := hw.compact_window hx.1 hx.2 hℓ hν hr hr' ht hg hc hL
    zero_le_one (mul_le_mul_of_nonneg_right (min_le_left _ _) hQ.le) hv hs' hH
    (by norm_num : (1:ℝ) ≤ 2) hh' hh (hu (le_max_left _ _)) (hu (min_le_left _ _))
    (mark_horizon hr ht z (localWidth ν r)) hm
  refine ⟨hw,hw₁.recenter hr hW _ (markCenter_position hW _ _ _),hw₂.recenter hr hW _ _,?_⟩
  have hb := hu (mark_order hr hy).le
  have he := (localTrack_action_iff hr hW hQ t z hb).mp (ha _ _ le_rfl hb le_rfl).1
  rwa [worldTime_local hr,worldTime_local hr] at he

end FPP3
