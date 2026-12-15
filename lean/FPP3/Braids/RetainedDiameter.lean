module

public import FPP3.Braids.MeasuredSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separation retained outside a short replacement interval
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


theorem PathChange.retained (h : PathChange a b s t U w w')
    (h' : PathChange a b s t U v₁ v₂)
    (hw : TrackHolder s t K w) (hv : TrackHolder s t K v₁)
    (hK : 0 ≤ K) (ha : s ≤ a) (hb : (b:ℝ)-a ≤ T)
    (hl : l ∈ Icc s t) :
    ∃ l' ∈ Icc s t, dist (w l) (v₁ l) ≤ dist (w' l') (v₂ l') + 2*K*√T := by
  by_cases hm : l ≤ a ∨ b ≤ l
  · refine ⟨l,hl,?_⟩
    rw [h.outside hl hm,h'.outside hl hm]
    exact le_add_of_nonneg_right (by positivity)
  push Not at hm
  have ha' : a ∈ Icc s t := ⟨ha,hm.1.le.trans hl.2⟩
  refine ⟨a,ha',?_⟩
  rw [h.outside ha' (.inl le_rfl),h'.outside ha' (.inl le_rfl)]
  have he : |(l:ℝ)-a| ≤ T := by
    rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hm.1.le))]
    exact (sub_le_sub (by exact_mod_cast hm.2.le) le_rfl).trans hb
  have hg := mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt he) hK
  linarith only [dist_triangle (w l) (w a) (v₁ l),dist_triangle (w a) (v₁ a) (v₁ l),
    (hw _ hl _ ha').trans hg,(hv _ hl _ ha').trans hg,dist_comm (v₁ a) (v₁ l)]

theorem mark_duration (r : ℚ) (y : MarkCenter) :
    (markStop r y:ℝ)-markStart r y ≤ 24*(r:ℝ) := by
  have he : markStop r y-markStart r y ≤ 24*r := by
    refine (sub_le_sub (min_le_right _ _) (le_max_right _ _)).trans ?_
    exact le_of_eq (by ring)
  exact_mod_cast he

end FPP3
