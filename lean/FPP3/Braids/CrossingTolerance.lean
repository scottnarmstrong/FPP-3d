module

public import FPP3.Braids.RecordConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a crossing window at a prescribed error probability
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem crossing_tolerance (hC : 0 < C) (hδ : 0 < δ) (B : ℝ) :
    ∃ H : ℝ, B ≤ H ∧ 0 ≤ H ∧ 2*exp (-(H^2/C)) ≤ δ := by
  let H := max B (√(C*log (2/δ)))
  have hh : √(C*log (2/δ)) ≤ H := le_max_right _ _
  have hp := (sqrt_nonneg _).trans hh
  have he : log (2/δ) ≤ H^2/C := by
    rw [le_div_iff₀ hC,mul_comm]
    rcases le_total (C*log (2/δ)) 0 with hz | hz
    · exact hz.trans (sq_nonneg _)
    · exact (sq_sqrt hz).symm.le.trans (pow_le_pow_left₀ (sqrt_nonneg _) hh 2)
  refine ⟨H,le_max_left _ _,hp,?_⟩
  rw [exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _),← div_le_iff₀' hδ]
  exact (log_le_iff_le_exp (by positivity)).mp he

theorem record_crossing_tolerance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ HasCrossingBound (recordField f σ L M j ω) t u B H} ≤ δ := by
  obtain ⟨C,hC,hh⟩ := record_crossing_failure hμ hrad hf hσ ha hb hX h hc hd hB
  obtain ⟨H,hH,hH',he⟩ := crossing_tolerance hC hδ B
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  intro t u ht
  have hk := (hj t u ht H hH').trans (ENNReal.ofReal_le_ofReal he)
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hk).trans_eq (ENNReal.toReal_ofReal hδ.le)

end FPP3
