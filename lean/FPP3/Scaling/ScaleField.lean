module

public import FPP3.Scaling.WindowAll
public import FPP3.Scaling.UniformWindow
public import FPP3.Scaling.VarianceEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A bounded range of reference lengths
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {N η δ C Q : ℝ} {m j : ℕ}

noncomputable def scaleField (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n Q : ℝ) : WhiteNoiseConfig (Pt 2) → RealField :=
  realSlowField hf hσ hb (fun _ => n) (0,fun _ => Q,1) 0

theorem scaleField_eq (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (he : slowScale M j (L j) = Q) :
    scaleField hf hσ hb (L j) Q = realSlowField hf hσ hb L M j := by
  funext ω
  ext z
  change slowField f σ (fun _ => L j) (0,fun _ => Q,1) 0 ω z.val.1.1 z.val.2.1 z.val.1.2 z.val.2.2 =
    slowField f σ L M j ω z.val.1.1 z.val.2.1 z.val.1.2 z.val.2.2
  have hh : slowScale (0,fun _ => Q,1) 0 (L j) = Q := by
    simp only [slowScale,slowAmplitude,slowIndex,Real.rpow_zero,mul_one]
  simp only [slowField,slowWidth,he,hh]

theorem scale_early_slope (hb : 0 ≤ b) (hn : 0 < n) (hN : n ≤ N)
    (hc : 0 < C) (hq : C ≤ Q) :
    earlySlope n Q (√(n*Q)) b ≤ (4*b+2)*(N/C) + 2*b := by
  have hp := hc.trans_le hq
  have hh := (Real.sq_sqrt (mul_pos hn hp).le)
  have he : √(n*Q) ≤ n + Q := by
    apply le_of_sq_le_sq _ (add_pos hn hp).le
    nlinarith only [hh,sq_nonneg n,sq_nonneg Q,mul_pos hn hp]
  have h₁ := (div_le_div_of_nonneg_right hN hp.le).trans
    (div_le_div_of_nonneg_left (hn.trans_le hN).le hc hq)
  refine le_trans (b := (4*b+2)*(n/Q)+2*b) ?_
    (add_le_add (mul_le_mul_of_nonneg_left h₁ (by positivity)) le_rfl)
  rw [earlySlope]
  field_simp
  linarith only [mul_le_mul_of_nonneg_left he hb]

theorem early_scale_field (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hT : 1 ≤ T) (hN : T ≤ N) (hc₀ : 0 < c₀) (hK : 0 < K)
    (hh : ∀ n : ℝ, T ≤ n → c₀ ≤ axisFluctuation μ id f σ n)
    (m : ℕ) (δ : ℝ) (hε : 0 < ε) :
    ∃ B η, 0 < η ∧ ∀ n ∈ Icc T N, ∀ ω, WindowControl
      (scaleField hf hσ hb n (K * axisFluctuation μ id f σ n) ω) m δ B η ε := by
  let C := K*c₀
  let A := (4*b+2)*(N/C) + 2*b
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hc : 0 < C := mul_pos hK hc₀
  have hN' := zero_lt_one.trans_le (hT.trans hN)
  have hA : 0 < A := by unfold A; positivity
  have hp := div_pos hε hA
  refine ⟨A*m,ε/A,hp,?_⟩
  intro n hn ω
  let Q := K * axisFluctuation μ id f σ n
  let M : SlowParameters := (0,fun _ => Q,1)
  have he : slowScale M 0 n = Q := by
    simp only [slowScale,slowAmplitude,slowIndex,M,Real.rpow_zero,mul_one]
  have hw : slowWidth M 0 n = √(n*Q) := by rw [slowWidth,he]
  have hn' := zero_lt_one.trans_le (hT.trans hn.1)
  have hq : C ≤ Q := mul_le_mul_of_nonneg_left (hh n hn.1) hK.le
  have hs : earlySlope n (slowScale M 0 n) (slowWidth M 0 n) b ≤ A := by
    rw [he,hw]
    exact scale_early_slope hb' hn' hn.2 hc hq
  exact early_window (L := fun _ => n) (M := M) hf hσ ha hb 0 m δ hn'
    ((hc.trans_le hq).trans_eq he.symm)
    (mul_le_mul_of_nonneg_right hs (Nat.cast_nonneg _))
    ((mul_le_mul_of_nonneg_right hs hp.le).trans_eq (mul_div_cancel₀ _ hA.ne')) ω

end FPP3
