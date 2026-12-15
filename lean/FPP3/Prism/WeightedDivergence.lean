module

public import FPP3.Prism.StripBalance
public import FPP3.Prism.StripContraction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Gaussian divergence bound with a possibly vanishing density
-/

public section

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


omit [Fintype ι] in
theorem stripDiv_sq_le (hm : 0 ≤ m x) (hV : ∀ i ∈ J, dm x i = m x * V x i)
    (hK : stripNormSq J (g x) ≤ K) :
    m x * stripDiv α J g dg x ^ 2 ≤ 2*stripBalance α J m dm g dg x +
      2*α^2*K*m x + 3*(m x * stripJacobianSq J dg x) + 2*K*(m x * stripNormSq J (V x)) := by
  have hh : 0 ≤ stripNormSq J (V x) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hx := stripMixed_le (g := g) (dg := dg) hm hV
  have hy := stripDensity_mul_le (g := g) hm hV (stripDiv α J g dg x)
  unfold stripBalance
  linarith only [hx,hy,mul_le_mul_of_nonneg_left hK (mul_nonneg hm hh),
    mul_le_mul_of_nonneg_left hK (mul_nonneg hm (sq_nonneg α))]

theorem stripBalance_moments (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg) :
    TestMoments (normalVector ι) (stripBalance α J m dm g dg) := by
  have he : stripBalance α J m dm g dg = fun x =>
      ∑ i ∈ J, ∑ j ∈ J, stripPair α m dm g dg i j x :=
    funext fun _ => (stripPair_sum _).symm
  rw [he]
  exact testMoments_sum J fun _ hi => testMoments_sum J fun _ hj => stripPair_moments hm hg hi hj

theorem weighted_divergence (hm : StripDensity α J m dm) (hg : StripJacobian α J g dg)
    (hp : ∀ x, 0 ≤ m x) (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hK : ∀ x, stripNormSq J (g x) ≤ K)
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) (normalVector ι)) :
    (∫ x, m x * stripDiv α J g dg x ^ 2 ∂normalVector ι) ≤
      2*α^2*K*(∫ x, m x ∂normalVector ι) + 3*(∫ x, m x * stripJacobianSq J dg x ∂normalVector ι) +
      2*K*(∫ x, m x * stripNormSq J (V x) ∂normalVector ι) := by
  have ha := hm.1.moments (normalVector ι)
  have he := (stripBalance_moments hm hg).integrable.const_mul (2:ℝ)
  have hf := ha.integrable.const_mul (2*α^2*K)
  have hj := (ha.mul hg.sq_moments).integrable.const_mul (3:ℝ)
  have ht := hi.const_mul (2*K)
  have hab : Integrable (fun x => 2*stripBalance α J m dm g dg x + 2*α^2*K*m x) (normalVector ι) :=
    he.add hf
  have hac : Integrable (fun x => 2*stripBalance α J m dm g dg x + 2*α^2*K*m x + 3*(m x * stripJacobianSq J dg x))
      (normalVector ι) := hab.add hj
  have hh := integral_mono (ha.mul (hg.div_moments.pow 2)).integrable (hac.add ht)
    (fun x => stripDiv_sq_le (hp x) (hV x) (hK x))
  simp only [Pi.add_apply] at hh
  rw [integral_add hac ht,integral_add hab hj,integral_add he hf,integral_const_mul,
    integral_const_mul,integral_const_mul,integral_const_mul,stripBalance_zero hm hg,mul_zero,
    zero_add] at hh
  exact hh

end FPP3
