module

public import FPP3.Prism.GradientChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A uniform lower bound for gradient energy in an age strip

The exceptional event is measurable and works for all prefixes of
all near minimizers, before any choice of path is made. Its probability
has a cubic prefactor in the trip length and exponential decay in the
strip scale.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.Curves

private theorem gradient_samples_fit {r L : ℝ} (hL : 1 ≤ L) (hr : 64 * L ≤ r) :
    ((2 * ⌈1 / (64 * L) * r⌉₊ : ℕ) : ℝ) * L ≤ r / 16 := by
  have hp := zero_lt_one.trans_le hL
  have hr' : 0 ≤ r := by linarith
  have hh := Nat.ceil_lt_add_one (show 0 ≤ 1 / (64 * L) * r by positivity)
  have he : 1 / (64 * L) * r * L = r / 64 := by field_simp
  push_cast
  linarith only [mul_lt_mul_of_pos_right hh hp, he, hr]

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {σ : ℝ → ℝ} {a b : ℝ}

theorem prefixPath_radius {γ : RectifiableCurve (Pt 2)} {ρ : Pt 2 → ℝ} {ε : ℝ} {y : Pt 2}
    (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ x, a ≤ ρ x ∧ ρ x ≤ b)
    (hε : 0 ≤ ε) (he : ε ≤ 1) (hγ : NearCurve ρ ε γ) (h0 : γ.toFun 0 = 0)
    (h1 : γ.toFun 1 = y) (t : ℝ) (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) :
    ‖(prefixPath γ t).toFun u‖ ≤ 1 + (b * ‖y‖ + 1) / a := by
  have hp := firstDepth_range γ t
  have hv := Icc_subset_Icc le_rfl hp.2 (subParam_mapsTo hp.1 hu)
  have hh := nearCurve_radius hρ ha hb hε hγ h0 _ hv
  rw [h1] at hh
  exact hh.trans ((div_le_div_of_nonneg_right (add_le_add le_rfl he) ha.le).trans
    (le_add_of_nonneg_left zero_le_one))

theorem prefix_gradient_lower (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hp : ∀ x, 0 ≤ f x) (hi : 0 < ∫ y, f y)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b)
    (hd : (∀ t, 0 < deriv σ t) ∨ ∀ t, deriv σ t < 0) :
    ∃ s H I A β r₀ : ℝ, 0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧
      0 < A ∧ 0 < β ∧ 1 ≤ r₀ ∧
      (∀ M : ℕ, ∃ U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ), CellFamily s H I U) ∧
      ∀ (y : Pt 2) {r : ℝ}, r₀ ≤ r →
        ∃ E : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet E ∧
          μ.real E ≤ (⌈3 * (1 + (b * ‖y‖ + 1) / a)⌉₊ : ℝ) ^ 3 * (1 / 2) ^ ⌈β * r⌉₊ ∧
          ∀ ν ∉ E, ∀ {γ : RectifiableCurve (Pt 2)} {ε : ℝ}, 0 ≤ ε → ε ≤ 1 →
            γ.toFun 0 = 0 → γ.toFun 1 = y → NearCurve (convolutionDensity f σ ν) ε γ →
            ∀ {t : ℝ}, 2 * r ≤ t → t ≤ Pt.lon y →
            ∀ {M : ℕ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}, CellFamily s H I U →
              1 + (b * ‖y‖ + 1) / a + 1 ≤ s * M →
              A * r ≤ ∑ i ∈ ageStrip (boxPoint (M := M) s) t (5 * r / 4) (7 * r / 4),
                pathGradient f σ U (prefixPath γ t) ν i ^ 2 := by
  obtain ⟨s,κ,z,hs,hs',hk,hz,hz'⟩ := kernel_patch hf hi
  obtain ⟨H,I,hH,hI,hex⟩ := exists_cell_family hs
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  let L := 1 + (b * 8 + 2) / a
  have hL : 1 ≤ L := le_add_of_nonneg_right (by positivity)
  let β := 1 / (64 * L)
  have hβ : 0 < β := by unfold β; positivity
  obtain ⟨R,hR,hcell⟩ := uniform_chain_bound hμ hf (zero_le_one.trans hL)
  obtain ⟨d,c,hd₀,hc,hd',hder⟩ := signed_derivative hσ hd hR
  let A := β * ((s / 2) * (c * (κ * I))) ^ 2
  have hA : 0 < A := by unfold A; positivity
  refine ⟨s,H,I,A,β,64*L,hs,hs',hH,hI,hA,hβ,by linarith,hex,?_⟩
  intro y r hr
  obtain ⟨E,hE,hprob,hgood⟩ := hcell (r := 1 + (b * ‖y‖ + 1) / a)
    (le_add_of_nonneg_right (by positivity)) ⌈β * r⌉₊
  refine ⟨E,hE,hprob,?_⟩
  intro ν hν γ ε hε he h0 h1 hγ t ht ht' M U hU hM
  have hm := (hσ.continuous.comp (continuous_noiseField hf ν)).measurable
  have hv : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by
    rw [h0,h1,Pt.lon_zero]
    exact ⟨by linarith,ht'⟩
  have hey : Pt.lon ((prefixPath γ t).toFun 1) = t := by
    rw [prefixPath_end]
    exact (depth_visits Pt.continuous_lon hv).2.2.1
  have hgap : b * 8 + ε < a * L := by
    unfold L
    rw [mul_add,mul_one,mul_div_cancel₀ _ ha.ne']
    linarith
  have hh := gradient_chain hU hs' hf hp hk hz hz' hσ hd₀ hc hd' hder hm ha
    (fun _ => hb _) hε (prefixPath_near hm (fun _ => (hb _).2) hγ t)
    ((prefixPath_start γ t).trans h0) hey
    (prefixPath_radius hm ha (fun _ => hb _) hε he hγ h0 h1 t)
    hM hL hgap (by linarith only [hr,hL]) ht (gradient_samples_fit hL hr) (hgood ν hν)
  refine le_trans ?_ hh
  unfold A
  rw [mul_right_comm]
  exact mul_le_mul_of_nonneg_right (Nat.le_ceil _) (sq_nonneg _)

end FPP3
