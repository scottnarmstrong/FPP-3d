module

public import FPP3.Slow.SlowRecords
public import FPP3.Braids.CriticalSlabLogs
public import FPP3.Braids.CriticalWidthLower
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Widths and logarithmic errors at fixed powers
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {M : SlowParameters} {a b A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ : ℝ} {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem slowWidth_square (hM : M.Valid) (j : ℕ) (hs : 0 < s) :
    slowWidth M j s ^ 2 = s * slowScale M j s :=
  sq_sqrt (mul_nonneg hs.le (slowScale_pos hM _ hs).le)

theorem slowScale_dilate (hM : M.Valid) (j : ℕ) (hs : 0 < s) (ht : 0 < t)
    (hd : 1 ≤ d) (hst : s ≤ d*t) : slowScale M j s ≤ d*slowScale M j t := by
  have ha := slowAmplitude_pos hM j
  have hχ : slowIndex M ≤ 1 := by linarith only [hM.2.1]
  have hh := (rpow_le_rpow hs.le hst hM.1.le).trans (dilation_power_le ht.le hd hχ)
  unfold slowScale
  linarith only [mul_le_mul_of_nonneg_left hh ha.le]

theorem slowWidth_dilate (hM : M.Valid) (j : ℕ) (hs : 0 < s) (ht : 0 < t)
    (hd : 1 ≤ d) (hst : s ≤ d*t) : slowWidth M j s ≤ d*slowWidth M j t := by
  have hd₀ := zero_lt_one.trans_le hd
  refine le_of_sq_le_sq ?_ (mul_nonneg hd₀.le (slowWidth_pos hM j ht).le)
  rw [mul_pow,slowWidth_square hM j hs,slowWidth_square hM j ht]
  have hh := mul_le_mul hst (slowScale_dilate hM j hs ht hd hst)
    (slowScale_pos hM j hs).le (mul_pos hd₀ ht).le
  linarith only [hh]

theorem slow_relative_width (h : SlowEnvelope P F M L)
    (hc : 0 < c) (d : ℝ) (hε : 0 < ε) :
    ∀ᶠ j in atTop, ∀ n ∈ Icc (c*(L j)) (d*(L j)), 256 ≤ n ∧ slowWidth M j n ≤ ε*n := by
  have hd := le_max_left (1:ℝ) d
  have hd₀ := zero_lt_one.trans_le hd
  have hl := Tendsto.const_mul_atTop hc (tendsto_slow_length h)
  have hw := (slow_width_ratio h).const_mul (max 1 d)
  rw [mul_zero] at hw
  filter_upwards [hl.eventually (eventually_ge_atTop (256:ℝ)),
    hw.eventually (ge_mem_nhds (mul_pos hε hc))] with j hj hq
  intro n hn
  have hn₁ := hj.trans hn.1
  have hn₀ : 0 < n := by linarith only [hn₁]
  have ht := slow_length_pos h j
  have hs := slowWidth_dilate h.1 j hn₀ ht hd (hn.2.trans
    (mul_le_mul_of_nonneg_right (le_max_right _ _) ht.le))
  rw [← mul_div_assoc,div_le_iff₀ ht] at hq
  exact ⟨hn₁,hs.trans (hq.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hn.1 hε.le))⟩

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem slow_width_lower (h : SlowEnvelope P F M L) :
    ∀ᶠ j in atTop, 1 ≤ slowWidth M j (L j) := by
  filter_upwards [(tendsto_slow_scale h).eventually (eventually_ge_atTop 1)] with j hj
  have hw := slowWidth_pos h.1 j (slow_length_pos h j)
  apply le_of_sq_le_sq _ hw.le
  rw [slowWidth_square h.1 j (slow_length_pos h j),one_pow]
  exact one_le_mul_of_one_le_of_one_le (h.2 j).1.1 hj

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}

theorem slow_slab_logs (h : SlowEnvelope P F M L)
    (hC : 0 < C) (hs : 0 < s) (hε : 0 < ε) :
    ∀ᶠ j in atTop, C * log (2 + s * L j) ^ 2 ≤ ε * slowScale M j (L j) := by
  obtain ⟨N,hN⟩ := exists_nat_gt s
  have hn : (0:ℝ) < N := hs.trans hN
  have hn' : 1 ≤ N := Nat.one_le_of_lt (by exact_mod_cast hn)
  have he := eventual_slab_logs hn' hC h.1.1
  filter_upwards [(tendsto_slow_length h).eventually he,
    (Tendsto.const_mul_atTop hε (tendsto_slowAmplitude h.1)).eventually
      (eventually_ge_atTop 1)] with j hj ha
  have hl := slow_length_pos h j
  have h₁ := log_le_log (by positivity : 0 < 2 + s * L j)
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right hN.le hl.le))
  have h₂ := pow_le_pow_left₀ (log_nonneg (by linarith [mul_pos hs hl] : 1 ≤ 2 + s * L j)) h₁ 2
  rw [slowScale,← mul_assoc]
  apply le_trans _ (hj ha le_rfl).2
  exact mul_le_mul (le_mul_of_one_le_right hC.le (by exact_mod_cast hn')) h₂
    (sq_nonneg _) (by positivity)

end

end FPP3
