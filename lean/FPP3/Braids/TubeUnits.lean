module

public import FPP3.Braids.BandPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The separation of the ordinary price, box width and tube radius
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}


def TubeUnits (r : ℚ) (W Q P R J : ℝ) : Prop :=
  0 < r ∧ 0 < W ∧ 0 < Q ∧ W^2 = (r:ℝ)*Q ∧ 1 ≤ P ∧ 100*P ≤ R ∧ (R+1)*W ≤ J

theorem TubeUnits.range (h : TubeUnits r W Q P₀ R J) :
    0 < W ∧ 0 < Q ∧ 1 ≤ P₀ ∧ 100 ≤ R ∧ R*W+W ≤ J ∧ 0 ≤ J := by
  obtain ⟨_,hw,hq,_,hp,hr,hj⟩ := h
  have he : 100 ≤ R := by linarith only [hp,hr]
  have hs : 0 < R := by linarith only [he]
  exact ⟨hw,hq,hp,he,by linarith only [hj],(by positivity : 0 ≤ (R+1)*W).trans hj⟩

theorem TubeUnits.short (h : TubeUnits r W Q P₀ R J)
    (hd : b-a ≤ 10*r) : 4*(11*P₀*Q)*((b:ℝ)-a) ≤ (R*W/3)^2 := by
  obtain ⟨_,_,hq,hw,hp,hr,_⟩ := h
  have he : 0 < P₀ := zero_lt_one.trans_le hp
  have ht : (b:ℝ)-a ≤ 10*(r:ℝ) := by exact_mod_cast hd
  have hh : 3960*P₀ ≤ R^2 := by
    nlinarith only [pow_le_pow_left₀ (by positivity) hr 2,mul_le_mul_of_nonneg_right hp he.le]
  calc
    _ ≤ 4*(11*P₀*Q)*(10*(r:ℝ)) := mul_le_mul_of_nonneg_left ht (by positivity)
    _ = 3960*P₀ * W^2 / 9 := by rw [hw]; ring
    _ ≤ R^2 * W^2 / 9 := by
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hh (sq_nonneg _)) (by norm_num)
    _ = _ := by ring

theorem TubeUnits.bridge_price (h : TubeUnits r W Q P₀ R J)
    (ha : r ≤ b-a) (hx : dist x z ≤ 4*W) (hy : dist y z ≤ W) :
    kinetic ((b:ℝ)-a) x y + 11*P₀*Q ≤ 24*P₀*Q := by
  obtain ⟨hr,hw,hq,he,hp,_,_⟩ := h
  have hi : (0:ℝ) < r := by exact_mod_cast hr
  have hj : (r:ℝ) ≤ (b:ℝ)-a := by exact_mod_cast ha
  have hh : dist x y ≤ 5*W := by
    linarith only [hx,hy,dist_triangle x z y,dist_comm z y]
  have hk : kinetic ((b:ℝ)-a) x y ≤ 13*Q := by
    rw [FPP3.kinetic,div_le_iff₀ (mul_pos (by norm_num) (hi.trans_le hj))]
    nlinarith only [pow_le_pow_left₀ dist_nonneg hh 2,he,
      mul_le_mul_of_nonneg_right hj hq.le,mul_nonneg hi.le hq.le]
  linarith only [hk,mul_le_mul_of_nonneg_right hp hq.le]

theorem TubeUnits.tube (h : TubeUnits r W Q P₀ R J)
    (hw : ∀ l ∈ Icc a b, dist (w l) z ≤ R*W)
    (hφ : ∀ l ∈ Icc a b, dist (φ l) z ≤ W) : FollowsTube φ J a b w := by
  intro l hl
  exact (dist_triangle_right _ _ z).trans
    ((add_le_add (hw l hl) (hφ l hl)).trans h.range.2.2.2.2.1)

end FPP3
