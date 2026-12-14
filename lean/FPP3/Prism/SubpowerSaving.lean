module

public import FPP3.Prism.FirstLevelSaving
public import FPP3.Prism.SubpowerRecords
import Mathlib.Tactic.Linarith

/-!
# A first-row saving on the same sequence as the entropy estimate

The conclusion uses the original deterministic mesh and all the
dyadic exposure levels simultaneously. No additional rate of decay
for the logarithm of the budget is required.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b D : ℝ}

theorem subpower_saving (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hxy : ∀ j l, (Γ j l).toFun 0 = 0 ∧ (Γ j l).toFun 1 = n j • e₁)
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν))) :
    ∃ (s H I A : ℝ) (U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)),
      0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧ 0 < A ∧
      (∀ M, CellFamily s H I (U M)) ∧
      ∀ᶠ j in atTop, FirstLevelSaving μ f σ a b s A (n j)
        (recordBudget (axisFluctuation μ id f σ) (n j)) (U (recordExtent (n j))) (Γ j) (sel j) := by
  obtain ⟨s,H,I,A,L₀,U,hs,hs',hH,hI',hA,_,hU,hsave⟩ :=
    first_level_saving hμ hpos hrad hf hI hσ ha hb hD hsign
  refine ⟨s,H,I,A,U,hs,hs',hH,hI',hA,hU,?_⟩
  have hh := recordBudget_subpower axisFluctuation_nonneg hn hsmall 11000
    (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hh,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop L₀),
    hn.eventually (eventually_ge_atTop (exp 2))] with j hB hL hn'
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨hv,hlog,_,_⟩ := recordBudget_dominates
    (axisFluctuation_nonneg (P := μ) (W := id) (f := f) (σ := σ) _) hn'
  have hvar := pow_le_pow_left₀ (axisFluctuation_nonneg _) hv 2
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hvar
  exact hsave (Γ j) (sel j) hp hL hlog hB hvar (hm j) (hxy j) (hnear j)

theorem continuum_subpower_saving {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → n ^ ε ≤
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)) :
    let μ := P.map W
    let V := axisFluctuation μ id f σ
    ∃ (n : ℕ → ℝ) (Γ : ℕ → ℕ → RectifiableCurve (Pt 2))
      (sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ),
      (∀ k, exp 2 ≤ n k) ∧ Tendsto n atTop atTop ∧
      Tendsto (fun k => log (recordBudget V (n k)) / (scaleCount (n k) : ℝ)) atTop (𝓝 0) ∧
      (∀ k, Measurable (sel k)) ∧ (∀ k j, (Γ k j).toFun 0 = 0 ∧ (Γ k j).toFun 1 = n k • e₁) ∧
      (∀ k ν, NearCurve (convolutionDensity f σ ν) (1 / n k) (Γ k (sel k ν))) ∧
      Tendsto (fun k => informationPerScale μ f σ (n k) (Γ k) (sel k)) atTop (𝓝 0) ∧
      ∃ (s H I A : ℝ) (U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)),
        0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧ 0 < A ∧
        (∀ M, CellFamily s H I (U M)) ∧
        ∀ᶠ j in atTop, FirstLevelSaving μ f σ a b s A (n j)
          (recordBudget (axisFluctuation μ id f σ) (n j)) (U (recordExtent (n j))) (Γ j) (sel j) := by
  intro μ V
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n,Γ,sel,h₀,hn,hsmall,hm,hxy,hnear,hinfo⟩ :=
    continuum_subpower_records hW hpos hrad hf hI hσ ⟨a,b,ha,hb⟩ hsign hfail
  exact ⟨n,Γ,sel,h₀,hn,hsmall,hm,hxy,hnear,hinfo,
    subpower_saving hμ hpos hrad hf hI hσ ha hb hD hsign hn hsmall hm hxy hnear⟩

end FPP3
