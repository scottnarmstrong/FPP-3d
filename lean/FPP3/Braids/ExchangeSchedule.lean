module

public import FPP3.Braids.ExchangeMagnitude
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform bounds on the number and spacing of possible exchanges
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem exchange_schedule (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hK : 0 < K) (R : ℝ) :
    ∃ M : ℕ, ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∃ (N : ℕ) (u : ℚ) (hu : 0 < u) (W Q : ℝ), 0 < N ∧ N ≤ M ∧ 0 < W ∧ 0 < Q ∧
        W^2 = (u:ℝ)*Q ∧ W*R ≤ 1 ∧ K ≤ N*Q ∧ K ≤ N ∧
        ShortBlocks (uniformTimes 0 u⁻¹ N) N ∧ RecordLaw (stretchLaw ν hu W Q) (ρ/2) := by
  obtain ⟨c,D,γ,hc,hD,_,hh⟩ := smaller_record hρ hr (by norm_num : (1:ℝ)/2 < 2/3)
  obtain ⟨v,hv,hv',hvR,hvK⟩ := small_exchange_ratio hc hK R
  refine ⟨⌈1/(v^γ/D)⌉₊,?_⟩
  intro ν hν
  obtain ⟨u,hu,W,Q,hW,hQ,h₀,h₁,h₂,h₃,hU,h'⟩ := hh ν hν v hv hv'
  obtain ⟨N,hN,hn,ht,hb⟩ := exchange_grid hu (h₁.trans hv')
  have hp : 0 < (u:ℝ) := by exact_mod_cast hu
  have he := exchange_magnitude hp hK hc
    ((Real.rpow_le_rpow hp.le h₁ (by norm_num : (0:ℝ) ≤ 1/3)).trans hvK) ht h₂
  refine ⟨N,u,hu,W,Q,hN,?_,hW,hQ,hU,?_,he,
    he.trans (mul_le_of_le_one_right (Nat.cast_nonneg _) h₃),hb,h'⟩
  · have hm := hn.trans ((one_div_le_one_div_of_le (by positivity) h₀).trans (Nat.le_ceil _))
    exact_mod_cast hm
  exact exchange_width hp h₃ hU ((mul_le_mul_of_nonneg_right h₁ (sq_nonneg _)).trans hvR)

theorem exchange_loss_cutoff (hp : 0 < p₁) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ N : ℕ, K ≤ N →
      exp (-(p₁*N/8)) + 18*exp (-(N:ℝ)) ≤ δ := by
  have he : Tendsto (fun s : ℝ => -(p₁*s/8)) atTop atBot :=
    by
      have ht := Tendsto.const_mul_atTop hp (tendsto_id : Tendsto (id : ℝ → ℝ) atTop atTop)
      simpa only [div_eq_mul_inv,Function.comp_def,id_eq] using tendsto_neg_atTop_atBot.comp
        (ht.atTop_mul_const (by norm_num : (0:ℝ) < (8:ℝ)⁻¹))
  have hh : Tendsto (fun s : ℝ => exp (-(p₁*s/8)) + 18*exp (-s)) atTop (𝓝 0) := by
    simpa only [mul_zero,add_zero,Function.comp_def] using
      (Real.tendsto_exp_atBot.comp he).add
        ((Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul (18:ℝ))
  obtain ⟨K,hK⟩ := eventually_atTop.mp
    ((eventually_gt_atTop (0:ℝ)).and (hh.eventually (ge_mem_nhds hδ)))
  exact ⟨K,(hK _ le_rfl).1,fun _ hn => (hK _ hn).2⟩

end FPP3
