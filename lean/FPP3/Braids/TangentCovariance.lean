module

public import FPP3.Braids.TangentRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A weighted estimate for the covariance remainder
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


theorem price_covariance_identity [IsProbabilityMeasure P] (hf : MemLp F₀ 2 P)
    (hu : MemLp U 2 P) (hv : MemLp V 2 P) (hd : MemLp D₀ 2 P)
    (he : (∫ ω, V ω ∂P) = ∫ ω, U ω ∂P) (s : ℝ) :
    covariance F₀ V P - covariance F₀ U P + s*(∫ ω, F₀ ω * D₀ ω ∂P) =
      ∫ ω, F₀ ω * (V ω - U ω + s*D₀ ω) ∂P := by
  rw [covariance_eq_sub hf hv,covariance_eq_sub hf hu,he]
  have hi : Integrable (fun ω => F₀ ω * V ω) P := hf.integrable_mul hv
  have hj : Integrable (fun ω => F₀ ω * U ω) P := hf.integrable_mul hu
  have hk : Integrable (fun ω => s*(F₀ ω * D₀ ω)) P := (hf.integrable_mul hd).const_mul s
  have hj' : Integrable (fun ω => F₀ ω * V ω - F₀ ω * U ω) P := hi.sub hj
  have hp (ω : Ω) : F₀ ω * (V ω - U ω + s*D₀ ω) =
      (F₀ ω * V ω - F₀ ω * U ω) + s*(F₀ ω * D₀ ω) := by ring
  simp_rw [hp]
  simp only [Pi.mul_apply]
  rw [integral_add hj' hk,integral_sub hi hj,integral_const_mul,sub_sub_sub_cancel_right]

theorem price_covariance_remainder [IsProbabilityMeasure P] (hf : MemLp F₀ 2 P)
    (hu : MemLp U 2 P) (hv : MemLp V 2 P) (hd : MemLp D₀ 2 P)
    (he : (∫ ω, V ω ∂P) = ∫ ω, U ω ∂P) (hz : (∫ ω, D₀ ω ∂P) = 0)
    (hK : 0 ≤ K) (ht : ∀ᵐ ω ∂P, V ω - U ω + s*D₀ ω ≤ K/2)
    (hb : ∀ᵐ ω ∂P, |V ω - U ω + s*D₀ ω| ≤ B) :
    (covariance F₀ V P - covariance F₀ U P + s*(∫ ω, F₀ ω * D₀ ω ∂P))^2 ≤
      (∫ ω, F₀ ω ^ 2 ∂P) * (B*K) := by
  let G (ω : Ω) := V ω - U ω + s*D₀ ω
  have hg : MemLp G 2 P := (hv.sub hu).add (hd.const_mul s)
  have hi := hv.integrable (by norm_num)
  have hj := hu.integrable (by norm_num)
  have hk := hd.integrable (by norm_num)
  have hh : (∫ ω, G ω ∂P) = 0 := by
    unfold G
    have h' : Integrable (fun ω => V ω - U ω) P := hi.sub hj
    rw [integral_add h' (hk.const_mul _),integral_sub hi hj,integral_const_mul,he,hz]
    ring
  have hp : 0 ≤ ∫ ω, F₀ ω ^ 2 ∂P := integral_nonneg fun _ => sq_nonneg _
  rw [price_covariance_identity hf hu hv hd he]
  exact (price_cauchy hf hg).trans
    (mul_le_mul_of_nonneg_left (mean_remainder_sq hg hh hK ht hb) hp)

end FPP3
