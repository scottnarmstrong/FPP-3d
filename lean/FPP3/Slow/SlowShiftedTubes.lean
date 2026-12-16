module

public import FPP3.Slow.SlowConfinementBounds
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowOrigin
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShift
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.ShiftedTube
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tube control after a space-time shift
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

theorem slow_physicalShift_start (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t : ℝ) (v : BraidSpace) :
    slowPhysicalShift L M j t v 0 = slowPoint L M j t v := by
  simp [slowPhysicalShift]

theorem slow_physicalShift_end (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t : ℝ) (v : BraidSpace) (u : ℝ) :
    slowPhysicalShift L M j t v (((u-t)*L j) • e₁) = slowPoint L M j u v := by
  have he : ((u-t)*L j) • e₁ = slowPoint L M j (u-t) 0 :=
    (braidPoint_axis _ _ _).symm
  rw [he,slow_physicalShift_point,sub_add_cancel,zero_add]

theorem slow_physicalShift_radius (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t : ℝ) (v : BraidSpace) (z : Pt 2) :
    ‖Pt.tr ((slowPhysicalShift L M j t v).symm z)‖ = dist (Pt.tr z) (slowWidth M j (L j) • v) := by
  rw [dist_eq_norm]
  have he := (slowPhysicalShift L M j t v).apply_symm_apply z
  apply_fun Pt.tr at he
  simp only [slowPhysicalShift,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,Pt.tr_add] at he
  change slowWidth M j (L j) • v + Pt.tr ((slowPhysicalShift L M j t v).symm z) = Pt.tr z at he
  rw [← he,add_sub_cancel_left]

theorem slow_loss_of_clearance {V : ℝ} (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hV : 0 ≤ V) (hH : 0 ≤ H)
    (hz : ∀ z, passageTime ρ u₁ z + passageTime ρ z u₂ ≤ passageTime ρ u₁ u₂ + 1 →
      ‖Pt.tr ((slowPhysicalShift L M j t v).symm z)‖ ^ 2 ≤ ((u-t)*L j) * V)
    (hC : ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) ρ u₁ u₂) :
    H^2 ≤ d / slowScale M j (L j) * V := by
  refine le_of_not_gt fun h' => hC ?_
  intro z he
  apply transverseTube_clearance
  refine le_of_not_gt fun hl' => ?_
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hq := slowScale_pos h.1 j hl
  have hk := hz z he
  rw [slow_physicalShift_radius] at hk
  have hh := (pow_le_pow_left₀ (mul_nonneg hH hw.le) hl'.le 2).trans hk
  rw [mul_pow,slowWidth_square h.1 j hl] at hh
  apply h'.not_ge
  rw [div_mul_eq_mul_div,le_div_iff₀ hq]
  exact le_of_mul_le_mul_left
    (by linarith only [hh,mul_le_mul_of_nonneg_right (slow_window_length h hc hs j).2.2 hV]) hl

theorem slow_shifted_window (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d → ∀ v : BraidSpace,
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 C U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω x y H, ‖x‖ ≤ B → ‖y‖ ≤ B → 0 ≤ H →
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v)) →
          H^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := slow_canonical_tubes hμ hrad hf hσ ha hb hX h hd
    (by positivity : 0 < √2 * B * max 1 (1/c))
  refine ⟨d * (C * max 1 d),by positivity,?_⟩
  filter_upwards [hh c hc] with j hj
  intro t u hs v
  have hn := slow_window_length h hc hs j
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hq := slowScale_pos h.1 j hl
  let g := slowPhysicalShift L M j t v
  let I := fiberBox (slowPoint L M j t v) (B*slowWidth M j (L j))
  let J := fiberBox (slowPoint L M j u v) (B*slowWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = slowPoint L M j t v from slow_physicalShift_start _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u v from slow_physicalShift_end _ _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = slowPoint L M j t v from slow_physicalShift_start _ _ _ _ _]
        exact fun _ hv => slow_window_radius h hc hs j hB hv)
    (by rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u v from slow_physicalShift_end _ _ _ _ _ _]
        exact fun _ hv => slow_window_radius h hc hs j hB hv)
  refine ⟨_,slow_window_tube_budget h hc hs hC hU,
    (fun ω => mul_nonneg (div_pos hd hq).le (hU' ω)),?_⟩
  intro ω x y H hx hy hH hC'
  have hx' : slowPoint L M j t (x+v) ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hx)
  have hy' : slowPoint L M j u (y+v) ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hy)
  exact slow_loss_of_clearance h hc hs (hU' ω) hH
    (fun z hz => hk ω _ hx' _ hy' z (hz.trans (add_le_add le_rfl (le_max_left _ _)))) hC'

theorem slow_shifted_tube (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d → ∀ v : BraidSpace,
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))} ≤
          ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_shifted_window hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs v H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u hs v
  have he := measure_ge_le_of_isOs hU zero_lt_one hC
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one,mul_div_cancel₀ _ hC.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨x,y,hx,hy,hC'⟩
  exact hk ω x y H hx hy hH hC'

end FPP3
