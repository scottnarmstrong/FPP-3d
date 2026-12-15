module

public import FPP3.Prism.SteinPotentialCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating the Stein estimate and absorbing the divergence term
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}
variable {A B C D₀ E₀ : (ι → ℝ) → ℝ}


noncomputable def linearCharge (K X R E : ℝ) : ℝ :=
  4*(steinCost*K^2)*K*X + 6*(steinCost*K^2)*K*R + (14*(steinCost*K^2)+2)*E

theorem linearCharge_mono (hk : 0 ≤ K) {X R X' R' E' : ℝ}
    (hx : X ≤ X') (hr : R ≤ R') (he : E ≤ E') :
    linearCharge K X R E ≤ linearCharge K X' R' E' := by
  have hc := steinCost_nonneg
  exact add_le_add (add_le_add (mul_le_mul_of_nonneg_left hx (by positivity))
    (mul_le_mul_of_nonneg_left hr (by positivity))) (mul_le_mul_of_nonneg_left he (by positivity))

theorem integral_stein_charge
    (ha : Integrable (fun w => m w * A w^2) (normalVector ι))
    (hb : Integrable (fun w => m w * B w) (normalVector ι))
    (hc : Integrable (fun w => m w * C w) (normalVector ι))
    (hd : Integrable (fun w => m w * D₀ w) (normalVector ι))
    (hA : (∫ w, m w * A w^2 ∂normalVector ι) ≤
      2*α^2*K*(∫ w, m w ∂normalVector ι) + 3*(∫ w, m w * C w ∂normalVector ι) +
      2*K*(∫ w, m w * B w ∂normalVector ι))
    (hC : (∫ w, m w * C w ∂normalVector ι) ≤ 2*(∫ w, m w * D₀ w ∂normalVector ι)) :
    Integrable (fun w => m w * steinCharge K (A w) (B w) (C w) (D₀ w)) (normalVector ι) ∧
    (∫ w, m w * steinCharge K (A w) (B w) (C w) (D₀ w) ∂normalVector ι) ≤
      linearCharge K (α^2 * (∫ w, m w ∂normalVector ι))
        (∫ w, m w * B w ∂normalVector ι) (∫ w, m w * D₀ w ∂normalVector ι) := by
  have he (w) : m w * steinCharge K (A w) (B w) (C w) (D₀ w) =
      steinCost*K^2 * ((2:ℝ)*(m w*A w^2) + 2*K*(m w*B w) + m w*C w) + 2*(m w*D₀ w) := by
    unfold steinCharge
    ring
  have hf : Integrable (fun w => (2:ℝ)*(m w*A w^2) + 2*K*(m w*B w)) (normalVector ι) :=
    (ha.const_mul _).add (hb.const_mul _)
  have hg : Integrable (fun w => (2:ℝ)*(m w*A w^2) + 2*K*(m w*B w) + m w*C w)
      (normalVector ι) := hf.add hc
  simp_rw [he]
  refine ⟨(hg.const_mul _).add (hd.const_mul _),?_⟩
  rw [integral_add (hg.const_mul _) (hd.const_mul _),integral_const_mul,
    integral_add hf hc,integral_add (ha.const_mul _) (hb.const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul]
  have hK := mul_nonneg steinCost_nonneg (sq_nonneg K)
  unfold linearCharge
  linarith only [mul_le_mul_of_nonneg_left hA hK,mul_le_mul_of_nonneg_left hC hK]

end FPP3
