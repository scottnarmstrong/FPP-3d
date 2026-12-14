module

public import FPP3.Prism.MovePrice
public import FPP3.Prism.RowShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing actual cosine tests on translated strips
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

noncomputable def arrayCosine (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (T : ℝ) (j : ℕ) (β : ℝ) : ℝ :=
  rowAverage n (fun i k => tripActual μ (cosineTest T) U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
    i k (β * rowRadius n j k) (rowRadius n j k))

theorem tripRegret_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (i k : ℕ) (h r : ℝ) :
    0 ≤ tripRegret μ U s f σ Q δ W c u n Γ sel i k h r :=
  integral_nonneg fun _ => abs_nonneg _

theorem arrayCosine_move (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ B)
    {T : ℝ} (hT : 0 < T) (j : ℕ)
    {m : ℕ} {d : ℝ}
    (hd : ∀ k ∈ exposureLevels n, (↑(m*rowRadius n j k) : ℝ)/(planeIndices n).card ≤ d) :
    abs (arrayCosine μ f σ a b s n B U Γ sel T j 1 - arrayCosine μ f σ a b s n B U Γ sel T j (1+(m : ℝ))) ≤
      2*T*(arrayRegret μ f σ a b s n B U Γ sel j 1 + arrayRegret μ f σ a b s n B U Γ sel j 2) +
      2*T*(arrayRegret μ f σ a b s n B U Γ sel j (1+(m : ℝ)) + arrayRegret μ f σ a b s n B U Γ sel j (2+(m : ℝ))) +
      2*d*(4*T^2) := by
  have hn' : 1 ≤ n := by linarith
  have hQ := pow_pos (zero_lt_one.trans_le hB) 1100
  have hδ := one_div_pos.mpr (pow_pos (zero_lt_one.trans_le hn') 100)
  have hδ' : 1/n^100 ≤ 1 := (div_le_one (pow_pos (zero_lt_one.trans_le hn') _)).mpr
    (one_le_pow₀ hn')
  have hx := tripActual_cosine_bounds μ hf hσ ha hb U s hQ hδ hδ' (B^5) (a/(4*b)) (tripMesh n) n Γ hsel
  have hg := tripRegret_nonneg μ U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
  unfold arrayCosine arrayRegret
  rw [← rowAverage_add,← rowAverage_add,← rowAverage_mul,← rowAverage_mul]
  apply rowAverage_shift (m := fun k => m * rowRadius n j k) hK
    (fun i k => hx i k _ _ _) (fun i k => hx i k _ _ _)
    (fun i k => mul_nonneg (by positivity) (add_nonneg (hg i k _ _) (hg i k _ _)))
    (fun i k => mul_nonneg (by positivity) (add_nonneg (hg i k _ _) (hg i k _ _))) _ hd
  intro i _ k _
  let r := (rowRadius n j k : ℝ)
  have hh := tripActual_cosine_move μ hf hσ ha hb U s hQ hδ hδ' (B^5) (a/(4*b)) (tripMesh n) n Γ hsel i k
    (m * rowRadius n j k) r r hT
  rw [show r+(↑(m*rowRadius n j k) : ℝ)+r = (2+(m : ℝ))*r by unfold r; push_cast; ring,
    show r+(↑(m*rowRadius n j k) : ℝ) = (1+(m : ℝ))*r by unfold r; push_cast; ring,
    show r+r = 2*r by ring] at hh
  simpa only [one_mul] using hh

end FPP3
