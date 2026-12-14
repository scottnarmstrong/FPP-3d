module

public import FPP3.Prism.ArrayRadius
public import FPP3.Prism.BudgetTerminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reference squares on the array

The final argument is the starting age in units of the row radius.
The three changes at a fixed plane start at one, two and three
times that radius.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

noncomputable def arraySquare (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) (β : ℝ) : ℝ :=
  freshRow μ (fun x => x^2) U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
    (fun k => β * rowRadius n j k) (fun k => (rowRadius n j k : ℝ))

theorem arraySquare_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) (β : ℝ) :
    0 ≤ arraySquare μ f σ a b s n B U Γ sel j β :=
  freshRow_sq_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

theorem arraySquare_one (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) :
    arraySquare μ f σ a b s n B U Γ sel j 1 =
      freshRow μ (fun x => x^2) U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
        (fun k => (rowRadius n j k : ℝ)) (fun k => (rowRadius n j k : ℝ)) := by
  simp only [arraySquare,one_mul]

theorem arraySquare_double [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hsel : Measurable sel)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n)
    {η : ℝ} (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1) {j : ℕ} (hj : j ≤ lastRow n B η) :
    (arraySquare μ f σ a b s n B U Γ sel j 2 + arraySquare μ f σ a b s n B U Γ sel j 3) / 2 -
      adjacentCost (stripEnergy f a b (a/(4*b)) D 4) * (rowSize n j/B^1100) ≤
      arraySquare μ f σ a b s n B U Γ sel (j+1) 1 := by
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  obtain ⟨hn₀,hK,hB,_,hb',_,_,_,_,_,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hh (k) (hk : k ∈ exposureLevels n) := rowRadius_bounds hn hL hB hBn hη hη' hj hk
  have hr (k) (hk : k ∈ exposureLevels n) : B^5 ≤ 4 * (rowRadius n j k : ℝ) := by
    have hu := (pow_le_pow_right₀ hb' (by decide : 5 ≤ 1000)).trans (hh k hk).1
    linarith only [hu,Nat.cast_nonneg (α := ℝ) (rowRadius n j k)]
  have he (k) (hk : k ∈ exposureLevels n) := (hh k hk).2.2.2.1
  simp only [arraySquare,rowRadius_succ,one_mul]
  exact freshRow_double (r := fun k => (rowRadius n j k : ℝ)) hf hσ ha hb hU hs hD hc (one_le_pow₀ hb')
    (pow_pos (zero_lt_one.trans_le hb') _) hδ hδ' hn₀ hK hsel (tripMesh n) Γ
    hr he (rowSize_ceiling hb' hη hη' hj)

end FPP3
