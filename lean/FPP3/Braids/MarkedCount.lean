module

public import FPP3.Braids.MarkedMeeting
public import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform multiplicity of the meeting marks at a fixed radius
-/

@[expose] public section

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


noncomputable def markingCost (B : ℝ) :=
  17 * (2*(⌈2*(B+1)⌉₊:ℝ)+3)^2

theorem markingCost_pos (B : ℝ) : 0 < markingCost B := by
  unfold markingCost
  positivity

theorem marked_count (hr : 0 < r) (hW : 0 < W) (hB : 0 ≤ B)
    (hw : FreeNear X ℓ p K w)
    (hG : ∀ y ∈ G, MarkedMeeting X ℓ p q K B r W y) :
    (G.card:ℝ) ≤ markingCost B := by
  classical
  rcases G.eq_empty_or_nonempty with h | ⟨y,hy⟩
  · rw [h,Finset.card_empty,Nat.cast_zero]
    exact (markingCost_pos _).le
  let T := Finset.Icc (y.1-8) (y.1+8)
  let S := siteLabels W ((B+1)*W)
  let F : MarkCenter → MarkCenter := fun z =>
    (z.1,z.2 + siteLabel W (w (centerTime r z-4*r)))
  have ht : T.card = 17 := by
    rw [show T = Finset.Icc (y.1-8) (y.1+8) from rfl,Int.card_Icc]
    omega
  have he : G ⊆ (T ×ˢ S).image F := by
    intro z hz
    have hh := hG z hz
    have hh' := hG y hy
    have h₁ := hh.time hh' hr
    have h₂ := hh'.time hh hr
    have hm : z.1 ∈ T := Finset.mem_Icc.mpr ⟨by omega,h₁⟩
    refine Finset.mem_image.mpr ⟨(z.1,z.2-siteLabel W (w (centerTime r z-4*r))),
      Finset.mem_product.mpr ⟨hm,hh.labels hW hB hw⟩,?_⟩
    exact Prod.ext rfl (sub_add_cancel _ _)
  have hc := (Finset.card_le_card he).trans Finset.card_image_le
  rw [Finset.card_product,ht] at hc
  have hs : (S.card:ℝ) ≤ (2*(⌈2*(B+1)⌉₊:ℝ)+3)^2 := by
    refine (siteLabels_card W ((B+1)*W)).trans_eq ?_
    rw [← mul_assoc,mul_div_cancel_right₀ _ hW.ne']
  exact (show (G.card:ℝ) ≤ 17*(S.card:ℝ) by exact_mod_cast hc).trans
    (mul_le_mul_of_nonneg_left hs (by norm_num))

open scoped Classical

theorem marked_count_filter (hr : 0 < r) (hW : 0 < W) (hB : 0 ≤ B)
    (hw : FreeNear X ℓ p K w) (G : Finset MarkCenter) (q : BraidSpace) :
    ((G.filter (MarkedMeeting X ℓ p q K B r W)).card:ℝ) ≤ markingCost B :=
  marked_count hr hW hB hw (fun _ hz => (Finset.mem_filter.mp hz).2)

end FPP3
