module

public import FPP3.Prism.PrefixPath
public import FPP3.Prism.LocalResponse
public import FPP3.Prism.GoodOccupation
import Mathlib.Tactic.Linarith

/-!
# A single active coordinate of the gradient

A good unit neighborhood on the path contributes a fixed amount to
one component. The rest of the path has the same sign, so revisiting
the neighborhood can only increase the absolute value.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {ν : WhiteNoiseConfig (Pt 2)} {γ : RectifiableCurve (Pt 2)}
  {d c R κ : ℝ} {z : Pt 2}

theorem arcMean_interval_lower {g : Pt 2 → ℝ} (hg : Continuous g) (hp : ∀ x, 0 ≤ g x)
    {l r : ℝ} (h : ∀ t ∈ Icc l r, c ≤ g (γ.toFun t)) (hlr : l ≤ r) :
    (γ.cumulativeLength r - γ.cumulativeLength l) * c ≤ arcMean γ g := by
  let A := Icc l r
  have ha : MeasurableSet A := measurableSet_Icc
  have he : (γ.cumulativeLength r - γ.cumulativeLength l) * c =
      ∫ t, A.indicator (fun _ => c) t ∂γ.arcLengthMeasure := by
    rw [integral_indicator ha, setIntegral_const, smul_eq_mul, measureReal_def]
    unfold A
    rw [γ.arcLengthMeasure_Icc,
      ENNReal.toReal_ofReal (sub_nonneg.mpr (γ.monotone_cumulativeLength hlr))]
  rw [he]
  refine integral_mono ((integrable_const _).indicator ha) (arc_continuous_integrable γ hg)
    fun t => ?_
  by_cases ht : t ∈ A
  · rw [indicator_of_mem ht]
    exact h t ht
  rw [indicator_of_notMem ht]
  exact hp _

theorem active_gradient (hU : CellFamily s H I U) (hs : s ≤ 1 / 8)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hp : ∀ x, 0 ≤ f x)
    (hk : 0 < κ) (hz : ‖z‖ ≤ 1) (hz' : ∀ y, dist y z ≤ 4 * s → κ ≤ f y)
    (hσ : ContDiff ℝ 2 σ) (hd : |d| = 1)
    (hd' : ∀ t, 0 ≤ d * deriv σ t) (hder : ∀ t, |t| ≤ R → c ≤ d * deriv σ t)
    {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hx : ‖γ.toFun u‖ + 1 ≤ s * M)
    (hlen : s ≤ γ.length.toReal)
    (hfield : ∀ y ∈ closedBall (γ.toFun u) 1, |noiseField f ν y| ≤ R) :
    ∃ i : BoxGrid M, dist (γ.toFun u) (boxPoint s i) ≤ 2 ∧
      (s / 2) * (c * (κ * I)) ≤ |pathGradient f σ U γ ν i| := by
  obtain ⟨i,hi,hresp⟩ := cellFamily_local_response hU hs hz hz' hx
  have hs₀ := hU.1
  obtain ⟨l,r,_,hlr,_,he,hball⟩ := arc_in_ball (δ := γ) (x := γ.toFun u)
    (show 0 ≤ s / 2 by positivity) (by linarith) hu (mem_closedBall_self (by positivity))
  let g := fun x => d * deriv σ (noiseField f ν x) * fieldResponse f (U i) x
  have hg : Continuous g := (continuous_const.mul
    ((hσ.continuous_deriv (by decide)).comp (continuous_noiseField hf ν))).mul
      (fieldResponse_continuous hf _)
  have hn : ∀ x, 0 ≤ g x := fun x =>
    mul_nonneg (hd' _) (cellFamily_nonneg hU hp _ x)
  have hm (t) (ht : t ∈ Icc l r) : c * (κ * I) ≤ g (γ.toFun t) := by
    have hh := mem_closedBall.mp (hball t ht)
    exact mul_le_mul (hder _ (hfield _ (mem_closedBall.mpr (by linarith))))
      (hresp _ (by linarith)) (mul_pos hk hU.2.2.1).le (hd' _)
  have hh := arcMean_interval_lower hg hn hm hlr
  rw [he] at hh
  have eq : arcMean γ g = d * pathGradient f σ U γ ν i := by
    unfold arcMean pathGradient g
    simp only [mul_assoc, arcMean, integral_const_mul]
  rw [eq] at hh
  refine ⟨i,hi,hh.trans ?_⟩
  simpa only [abs_mul, hd, one_mul] using le_abs_self (d * pathGradient f σ U γ ν i)

end FPP3
