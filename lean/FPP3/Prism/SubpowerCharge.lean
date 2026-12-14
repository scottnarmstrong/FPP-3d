module

public import FPP3.Prism.TransportError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A signed obstruction on subpower sequences

Any bound forcing the absolute regrets to vanish and controlling
the signed sum from above, in the indicated order of limits,
is incompatible with the endpoint estimates.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem subpower_charge (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D)
    {U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hU : ∀ M, CellFamily s H I (U M)) (hs : s ≤ 1)
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    {A : ℝ} (hA : 0 < A)
    (hfirst : ∀ᶠ j in atTop, savingProbability * (√A/4) / 2 ≤
      2 * √(arraySquare μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j) 0 1) +
        arrayRegret μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j) 0 2)
    (hlast : Tendsto (fun j => arraySquare μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j)
      (lastRow (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
        (terminalRatio (axisFluctuation μ id f σ) (n j))) 1) atTop (𝓝 0)) :
    let V := axisFluctuation μ id f σ
    let B := fun j => recordBudget V (n j)
    let J := fun j => lastRow (n j) (B j) (terminalRatio V (n j))
    let R := fun j => totalRegret μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j)
    let F := fun j => cosineDefect μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j)
    ∃ c : ℝ, 0 < c ∧ ∀ T : ℝ, 0 < T → ∀ᶠ j in atTop,
      c ≤ (4*T+1) * R j (J j) + F j T (J j) := by
  intro V B J R F
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let c := savingProbability * (√A/4) / 2
  have hp₀ := savingProbability_pos
  have hc : 0 < c := by unfold c; positivity
  let c₀ := min (c/2) ((c/4)^2)
  have hc₀ : 0 < c₀ := lt_min (by positivity) (by positivity)
  refine ⟨c₀/2,half_pos hc₀,?_⟩
  intro T hT
  let S := fun j => arraySquare μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j)
  let C := adjacentCost (stripEnergy f a b (a/(4*b)) D 4)
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hv := hlast.add (((tendsto_terminalRatio hsmall).const_mul 3).const_mul C)
  have hu := hv.add ((subpower_plane_loss haV hn hsmall).const_mul (8*T^2))
  simp only [mul_zero,add_zero] at hu
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    (tendsto_terminalRatio hsmall).eventually_le_const zero_lt_one,hfirst,
    hu.eventually_le_const (half_pos hc₀)] with j hB hL hn' hη' hfi herr
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  obtain ⟨_,_,hb',hlogB,_⟩ := row_scale_bounds hp hL hlog hB
  have hη := terminalRatio_pos (haV _) hn'
  have hd := terminal_cutoff hp hL hb' hlogB hη hη' (terminalRatio_fourth (haV _) hn')
  have ht := array_transport μ hf hσ ha hb hD (hU (recordExtent (n j))) hs (Γ j) (hm j) hp hL
    hlog hB hd hη' hT
  have hy : 0 ≤ S j 0 1 := arraySquare_nonneg μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j) 0 1
  have hr := arrayRegret_nonneg μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j) 0 2
  have hh : c₀ ≤ S j 0 1 + R j (J j) :=
    (root_charge hc hy hr hfi).trans (add_le_add le_rfl (initialRegret_le μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j) (J j)))
  change S j 0 1 ≤ S j (J j) 1 + C * (3 * terminalRatio V (n j)) +
    (4*T*R j (J j) + 8*T^2*((J j : ℝ)/log (n j)^100)) + F j T (J j) at ht
  change S j (J j) 1 + C * (3 * terminalRatio V (n j)) +
    8*T^2*((J j : ℝ)/log (n j)^100) ≤ c₀/2 at herr
  linarith only [hh,ht,herr]

end FPP3
