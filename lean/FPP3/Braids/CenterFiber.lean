module

public import FPP3.Braids.CenterTimeCell
public import FPP3.Braids.CenterLabelCell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The space-time multiplicity of one fine center
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {o₀ o₁ : MeshSite ν (1/5) n} {J₀ : Finset (MeshSite ν (1/5) n)}


theorem center_fiber_raw (hν : MomentLimit ν) (hr : 0 < r)
    (hr' : (r:ℝ) ≤ 1) (hh : dyadicSize n ≤ (r:ℝ))
    (hf : ∀ o ∈ J₀, meshCenter ν r o = y₀) :
    (J₀.card:ℝ) ≤ 507 * ((r:ℝ)/dyadicSize n) *
      (localWidth ν r / motionWidth ν (1/5) n)^2 := by
  let W := motionWidth ν (1/5) n
  let V := localWidth ν r
  let S := siteLabels W ((V/W+1)*W)
  let T := centerTicks n (centerTime r y₀) r
  let k := siteLabel W (centerPosition V y₀)
  let F : MeshSite ν (1/5) n → MarkCenter := fun o => ((o.1.val:ℤ),o.2.val-k)
  have hw : 0 < W := motionWidth_pos hν (by norm_num) n
  have hw' : W ≤ V := localWidth_mono hν (dyadicSize_pos _) hh hr'
  have hv := hw.trans_le hw'
  have hm : Set.MapsTo F (↑J₀) (↑(T ×ˢ S)) := by
    intro o ho
    have ht : centerTime r (meshCenter ν r o) ≤ meshSiteTime o ∧
        meshSiteTime o < centerTime r (meshCenter ν r o) + r :=
      markCenter_time hr V _ _
    have hl := meshCenter_offset o hw hv
    rw [hf o ho] at ht hl
    exact Finset.mem_product.mpr ⟨centerTicks_mem o ht.1 ht.2,hl⟩
  have hi : Function.Injective F := by
    intro x y he
    have h₁ : (x.1.val:ℤ) = y.1.val := congrArg Prod.fst he
    have h₂ : x.2.val-k = y.2.val-k := congrArg Prod.snd he
    exact Prod.ext (Fin.ext (by exact_mod_cast h₁)) (Subtype.ext (sub_left_inj.mp h₂))
  have hc := Finset.card_le_card_of_injOn F hm hi.injOn
  rw [Finset.card_product] at hc
  have ht := centerTicks_card hh (centerTime r y₀)
  have hs := siteLabels_ratio_card hw hw'
  have h₀ : (J₀.card:ℝ) ≤ T.card * (S.card:ℝ) := by exact_mod_cast hc
  exact h₀.trans ((mul_le_mul ht hs (Nat.cast_nonneg _) ((Nat.cast_nonneg _).trans ht)).trans_eq
    (by unfold W V;ring))

end FPP3
