module

public import FPP3.Scaling.WindowHigh
public import FPP3.Braids.EarlyModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Deterministic control from the ellipticity bound
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {α B η ε δ : ℝ}

theorem early_window (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (j : ℕ) (R : ℕ) (α : ℝ) (hl : 0 < L j) (hscale : 0 < slowScale M j (L j))
    (hB : earlySlope (L j) (slowScale M j (L j)) (slowWidth M j (L j)) b * R ≤ B)
    (hε : earlySlope (L j) (slowScale M j (L j)) (slowWidth M j (L j)) b * η ≤ ε)
    (ω : WhiteNoiseConfig (Pt 2)) :
    WindowControl (realSlowField hf hσ hb L M j ω) R α B η ε := by
  let S := slowChord f σ L M j ω
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hw : 0 < slowWidth M j (L j) := Real.sqrt_pos_of_pos (mul_pos hl hscale)
  have he (p q : TimePoint × TimePoint) (hp : ‖p‖ ≤ (R:ℝ)) (hq : ‖q‖ ≤ (R:ℝ))
      {δ U : ℝ} (hd : dist p q ≤ δ)
      (hu : earlySlope (L j) (slowScale M j (L j)) (slowWidth M j (L j)) b * δ ≤ U) :
      |S p.1 p.2 - S q.1 q.2| ≤ U := by
    simp only [Prod.norm_def,max_le_iff,Prod.dist_eq,Real.dist_eq] at hp hq hd
    exact early_modulus hm hb' (fun _ => (hb _).2) hl hscale hw hd.1.1 hd.2.1 hu
      _ _ _ _ _ hp.1.2 hp.2.2 hq.1.2 hq.2.2 hd.1.2 hd.2.2
  intro z hz
  have he₀ := he z.val 0 hz.1 (by simp) (by rw [dist_zero_right]; exact hz.1 : dist z.val 0 ≤ (R:ℝ)) hB
  have h₀ : S (0 : TimePoint × TimePoint).1 (0 : TimePoint × TimePoint).2 = 0 := by
    have hid (x) : passageTime (convolutionDensity f σ ω) x x = 0 :=
      le_antisymm ((passageTime_le_mul_dist (fun _ => (hb _).2) hb' x x).trans_eq
        (by simp)) (passageTime_nonneg _ _ _)
    change S 0 0 = 0
    simp only [S,slowChord,slowField,directedCost,hid,sub_self,zero_mul,zero_div]
  rw [h₀,sub_zero] at he₀
  exact ⟨he₀,fun z' hz' hd =>
    (le_abs_self _).trans (he z.val z'.val hz.1 hz'.1 hd hε)⟩

end FPP3
