module

public import FPP3.Prism.ArrayCosine
public import FPP3.Prism.Telescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One row of the cosine mismatch and the four regret charges

The total charge includes the terminal row. This convention
also controls the separate first-row endpoint charge.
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

noncomputable def rowRegret (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) : ℝ :=
  arrayRegret μ f σ a b s n B U Γ sel j 1 + arrayRegret μ f σ a b s n B U Γ sel j 2 +
  arrayRegret μ f σ a b s n B U Γ sel j 3 + arrayRegret μ f σ a b s n B U Γ sel j 4

noncomputable def totalRegret (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (J : ℕ) : ℝ :=
  ∑ j ∈ Finset.range (J+1), rowRegret μ f σ a b s n B U Γ sel j

noncomputable def arrayTests (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (T : ℝ) (i : Fin 3) (j : ℕ) : ℝ :=
  arrayCosine μ f σ a b s n B U Γ sel T j (1+(i.val : ℝ))

noncomputable def arraySquares (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (i : Fin 3) (j : ℕ) : ℝ :=
  arraySquare μ f σ a b s n B U Γ sel j (1+(i.val : ℝ))

theorem rowRegret_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) :
    0 ≤ rowRegret μ f σ a b s n B U Γ sel j := by
  have hh := arrayRegret_nonneg μ f σ a b s n B U Γ sel j
  unfold rowRegret
  exact add_nonneg (add_nonneg (add_nonneg (hh _) (hh _)) (hh _)) (hh _)

theorem initialRegret_le (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (J : ℕ) :
    arrayRegret μ f σ a b s n B U Γ sel 0 2 ≤ totalRegret μ f σ a b s n B U Γ sel J := by
  have hh := arrayRegret_nonneg μ f σ a b s n B U Γ sel 0
  refine le_trans ?_ (Finset.single_le_sum (f := rowRegret μ f σ a b s n B U Γ sel)
    (s := Finset.range (J+1)) (fun j _ => rowRegret_nonneg μ f σ a b s n B U Γ sel j)
    (Finset.mem_range.mpr (Nat.zero_lt_succ J)))
  unfold rowRegret
  linarith only [hh 1,hh 3,hh 4]

theorem cosine_row_mismatch (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ B)
    {T : ℝ} (hT : 0 < T) (j : ℕ)
    {d : ℝ} (hd : ∀ k ∈ exposureLevels n, (↑(2*rowRadius n j k) : ℝ)/(planeIndices n).card ≤ d) :
    abs (arrayTests μ f σ a b s n B U Γ sel T 0 j - (arrayTests μ f σ a b s n B U Γ sel T 1 j +
        arrayTests μ f σ a b s n B U Γ sel T 2 j) / 2) ≤
      4*T*(rowRegret μ f σ a b s n B U Γ sel j) + 2*d*(4*T^2) := by
  have hd' (k) (hk : k ∈ exposureLevels n) :
      (↑(1*rowRadius n j k) : ℝ)/(planeIndices n).card ≤ d :=
    (div_le_div_of_nonneg_right (by exact_mod_cast Nat.mul_le_mul_right _ (by decide : 1 ≤ 2))
      (Nat.cast_nonneg _)).trans (hd k hk)
  have he := arrayCosine_move μ hf hσ ha hb U s Γ hsel hn hK hB hT j (m := 1) hd'
  have hf' := arrayCosine_move μ hf hσ ha hb U s Γ hsel hn hK hB hT j (m := 2) hd
  have hg (β) := mul_nonneg hT.le (arrayRegret_nonneg μ f σ a b s n B U Γ sel j β)
  unfold arrayTests rowRegret
  norm_num only [Fin.val_zero,Fin.val_one,Fin.val_two,Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat,
    add_zero] at he hf' ⊢
  obtain ⟨hl,hu⟩ := abs_le.mp he
  obtain ⟨hl',hu'⟩ := abs_le.mp hf'
  exact abs_le.mpr ⟨by linarith only [hl,hl',hg 1,hg 2,hg 3,hg 4],
    by linarith only [hu,hu',hg 1,hg 2,hg 3,hg 4]⟩

end FPP3
