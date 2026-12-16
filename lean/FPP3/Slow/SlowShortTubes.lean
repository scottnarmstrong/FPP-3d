module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowOrigin
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShift
public import FPP3.Slow.SlowShiftedTubes
public import FPP3.Slow.SlowShortRadius
public import FPP3.Braids.ShortTubes
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Short tubes in fixed-power units
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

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

theorem slow_small_window_budget (h : SlowEnvelope P F M L)
    (hs : 0 < s) (hC : 0 < C)
    {U : Ω → ℝ} (hU : IsOs P 1 (C/s*slowScale M j (s*L j)) U) :
    IsOs P 1 (C * s^(slowIndex M)) (fun ω => s / slowScale M j (L j) * U ω) := by
  have hl := slow_length_pos h j
  have hq := slowScale_pos h.1 j hl
  have hq' := slowScale_pos h.1 j (mul_pos hs hl)
  have hV := (isOs_mul_iff (div_pos hs hq)).mpr hU
  refine hV.mono_scale zero_le_one (by positivity) ?_
  rw [div_mul_eq_mul_div,div_le_iff₀ hq,← mul_assoc,mul_div_cancel₀ _ hs.ne',mul_assoc]
  rw [slowScale_rescale _ _ hs.le hl.le]

theorem slow_small_shifted_window (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ v : BraidSpace,
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C*s^(slowIndex M)) U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω x y H, ‖x‖ ≤ B*√s → ‖y‖ ≤ B*√s → 0 ≤ H →
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v)) →
          H^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := slow_canonical_scale_tubes hμ hrad hf hσ ha hb hX h zero_lt_one B
  refine ⟨C,hC,?_⟩
  intro s hs hs'
  have hBs := mul_pos hB (sqrt_pos_of_pos hs)
  filter_upwards [hh s (√2 * (B * √s) * max 1 (1/s)) hs hs' (by positivity) (short_radius_square hs hs' B) s hs] with j hj
  intro t u he v
  have hr : u-t ∈ Icc s 1 := ⟨he.ge,he.le.trans hs'⟩
  have hn := slow_window_length h hs hr j
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hq := slowScale_pos h.1 j hl
  let g := slowPhysicalShift L M j t v
  let I := fiberBox (slowPoint L M j t v) (B*√s*slowWidth M j (L j))
  let J := fiberBox (slowPoint L M j u v) (B*√s*slowWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = slowPoint L M j t v from slow_physicalShift_start _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hBs hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u v from slow_physicalShift_end _ _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hBs hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = slowPoint L M j t v from slow_physicalShift_start _ _ _ _ _]
        exact fun _ hv => slow_window_radius h hs hr j hBs hv)
    (by rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u v from slow_physicalShift_end _ _ _ _ _ _]
        exact fun _ hv => slow_window_radius h hs hr j hBs hv)
  rw [he] at hU
  refine ⟨_,slow_small_window_budget h hs hC hU,
    (fun ω => mul_nonneg (div_pos hs hq).le (hU' ω)),?_⟩
  intro ω x y H hx hy hH hC'
  have hx' : slowPoint L M j t (x+v) ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hx)
  have hy' : slowPoint L M j u (y+v) ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hy)
  exact slow_loss_of_clearance h hs (show u-t ∈ Icc s s from ⟨he.ge,he.le⟩) (hU' ω) hH (hk ω _ hx' _ hy') hC'

theorem slow_small_shifted_tube (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ v : BraidSpace,
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ B*√s ∧ ‖y‖ ≤ B*√s ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))} ≤
          ENNReal.ofReal (2*exp (-(H^2/(C*s^(slowIndex M))))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_small_shifted_window hμ hrad hf hσ ha hb hX h hB
  refine ⟨C,hC,?_⟩
  intro s hs hs'
  have hC₀ : 0 < C*s^(slowIndex M) := by positivity
  filter_upwards [hh s hs hs'] with j hj
  intro t u he v H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u he v
  have he := measure_ge_le_of_isOs hU zero_lt_one hC₀
    (by positivity : 0 ≤ H^2/(C*s^(slowIndex M)))
  rw [rpow_one,mul_div_cancel₀ _ hC₀.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨x,y,hx,hy,hC'⟩
  exact hk ω x y H hx hy hH hC'

end FPP3
