module

public import FPP3.Prism.RowTerminal
public import FPP3.Prism.BudgetHorizontal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Unconditional estimate for the terminal reference row

Only the numerical scale hypotheses and the model inputs remain.
The constants can be fixed before choosing the trip and the cell family.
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

theorem budget_terminal (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ L₀ K : ℝ, 2048 ≤ L₀ ∧ 0 < K ∧
      ∀ {M : ℕ} {s H I n B : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {r : ℕ → ℕ},
      CellFamily s H I U → s ≤ 1 → 0 < n → L₀ ≤ log n → 1+log (2+n) ≤ B → B^11000 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B^2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      (∀ k ∈ exposureLevels n, B^1000 ≤ (r k : ℝ) ∧ (r k : ℝ)^2 ≤ n ∧
        1 / log n ^ 6 ≤ √(exposureVariance k*r k)) →
      ∀ η : ℝ, 0 < η → η ≤ 1 →
      (∀ k ∈ exposureLevels n, η/2 ≤ √(exposureVariance k*r k)/B^1100 ∧
        √(exposureVariance k*r k)/B^1100 ≤ η) →
      freshRow μ (fun x => x^2) U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
        (fun k => (r k : ℝ)) (fun k => (r k : ℝ)) ≤
        4 * K * ((1 / (scaleCount n : ℝ) + rowTilt n B) / η + η) := by
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  obtain ⟨L,hL,hhor⟩ := budget_horizontal hμ hrad hf hσ.continuous ha hb
  obtain ⟨B₀,_,hinfo⟩ := trip_information_sum hμ hpos hrad hf hI hσ ha hb hsign
  obtain ⟨A,hA,hterm⟩ := terminal_row_bound hμ hf hσ ha hb hD hc
  let C := rowCharge f a b (a/(4*b)) D
  let K := max 1 (max A C)
  have hk : 1 ≤ K := le_max_left _ _
  refine ⟨max L B₀,K,hL.trans (le_max_left _ _),zero_lt_one.trans_le hk,?_⟩
  intro M s H I n B U Γ sel r hU hs hn hbig hlog hBn hv hsel hxy hnear hr η hη hη' hnorm
  obtain ⟨hL',hB₀⟩ := max_le_iff.mp hbig
  obtain ⟨hn₀,hK,hB,hB',hb',_,hn₁,_,hu',hm,hδ,hδ'⟩ :=
    row_scale_bounds hn (hL.trans hL') hlog hBn
  have hJ := hinfo Γ sel (hB₀.trans hB) hlog hn₁ hv (one_div_pos.mpr hn).le
    le_rfl hm hu' hsel hxy hnear
  have hQ := pow_pos (zero_lt_one.trans_le hb') 1100
  have hr' (k) (hk : k ∈ exposureLevels n) : B^5 ≤ 4*(r k : ℝ) := by
    have hh := (pow_le_pow_right₀ hb' (by decide : 5 ≤ 1000)).trans (hr k hk).1
    linarith only [hh,Nat.cast_nonneg (α := ℝ) (r k)]
  have he := hterm (r := fun k => r k) hU hs (one_le_pow₀ hb') hQ hδ hδ' hn₀ hK hB'
    hsel hJ hr' hη hη' hnorm
  have hh := hhor hU hs hn hL' hlog hBn hsel hxy hnear hr
  have haK : A ≤ K := le_trans (le_max_left _ _) (le_max_right _ _)
  have hcK : C ≤ K := le_trans (le_max_right _ _) (le_max_right _ _)
  apply le_of_mul_le_mul_left _ (show 0 < η/4 by positivity)
  refine he.trans ?_
  have hi := mul_le_mul_of_nonneg_right hk
    (by positivity : 0 ≤ 1 / (scaleCount n : ℝ))
  have hj := mul_le_mul_of_nonneg_right hcK (rowTilt_pos hK hB').le
  have ht := mul_le_mul_of_nonneg_left haK (sq_nonneg η)
  refine (add_le_add (add_le_add (hh.trans ((one_mul _).symm.trans_le hi)) hj) ht).trans_eq ?_
  field_simp

end FPP3
