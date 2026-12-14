module

public import FPP3.Prism.LargeTripSaving
public import FPP3.Prism.FirstRange
import Mathlib.Tactic.Linarith

/-!
# Averaged saving at the initial dyadic row

All exposure levels in the full range use one common family of grid
coordinates and the same selected near-minimizing path.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

def FirstLevelSaving (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s A n B : ℝ)
    (U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) : Prop :=
  ∀ k ∈ exposureLevels n,
    (planeIndices n).card * savingProbability ≤
      ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid (recordExtent n))).real
        (tripSavingEvent U s (exposureVariance k) f σ (B ^ 1100) (1/n ^ 100) (B ^ 5)
          (a / (4*b)) (tripMesh n) n (firstRadius n k) Γ sel i
          (√(exposureVariance k * (A * firstRadius n k)) / 4))

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b D : ℝ}

theorem first_level_saving (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ (s H I A L₀ : ℝ) (U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)),
      0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧ 0 < A ∧ 2048 ≤ L₀ ∧
      (∀ M, CellFamily s H I (U M)) ∧
      ∀ {n B : ℝ} (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      0 < n → L₀ ≤ log n → 1 + log (2 + n) ≤ B → B ^ 11000 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      FirstLevelSaving μ f σ a b s A n B (U (recordExtent n)) Γ sel := by
  obtain ⟨s,H,I,A,L₀,hs,hs',hH,hI',hA,_,hfam,hsave⟩ :=
    large_trip_saving hμ hpos hrad hf hI hσ ha hb hD hsign
  choose U hU using hfam
  refine ⟨s,H,I,A,max 2048 L₀,U,hs,hs',hH,hI',hA,le_max_left _ _,hU,?_⟩
  intro n B Γ sel hn hbig hlog hBn hv hsel hxy hnear k hk
  obtain ⟨hL,hL'⟩ := max_le_iff.mp hbig
  have hB := log_le_record_scale hn hlog
  have hb₁ : 1 ≤ B := by linarith
  have hBn' := (pow_le_pow_right₀ hb₁ (by decide : 1100 ≤ 11000)).trans hBn
  obtain ⟨hp,hr,hr',hl,hu⟩ := first_level_conditions hn hL hB hBn hk
  exact hsave Γ sel hn hL' hlog hBn' hv hsel hxy hnear (hU _) hp hr hr' hl hu

end FPP3
