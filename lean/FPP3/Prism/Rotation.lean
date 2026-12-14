module

public import FPP3.Prism.TurnShortcut
public import FPP3.Prism.LikelyRecord
import Mathlib.Tactic.Linarith

/-!
# The transverse tail estimate in the convolution model

On the alignment event, a displacement larger than a fixed multiple
of the square root of n times the deviation cutoff D permits one of
four rotations. Each rotation costs at most two ordinary passage-time
tails.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric Real
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem four_signed_coordinates {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {E : Set Ω} {H q : ℝ} (hH : 0 ≤ H)
    (X : Ω → EuclideanSpace ℝ (Fin 2))
    (h : ∀ i : Fin 2, ∀ z : ℝ, |z| = 1 → P.real {ω ∈ E | H ≤ z * X ω i} ≤ q) :
    P.real {ω ∈ E | 2 * H < ‖X ω‖} ≤ 4 * q := by
  let A (i : Fin 2) := {ω ∈ E | H ≤ |X ω i|}
  have hi (i : Fin 2) : P.real (A i) ≤ q + q := by
    refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans
      (add_le_add (h i 1 (by simp)) (h i (-1) (by simp))))
    intro ω hω
    rcases le_abs.mp hω.2 with hpos|hneg
    · exact Or.inl ⟨hω.1, by simpa using hpos⟩
    exact Or.inr ⟨hω.1, by simpa using hneg⟩
  have hh : {ω ∈ E | 2 * H < ‖X ω‖} ⊆ A 0 ∪ A 1 := by
    intro ω hω
    by_contra hn
    have hu (i : Fin 2) (ha : ω ∉ A i) : X ω i ^ 2 ≤ H ^ 2 := by
      exact sq_le_sq.mpr ((le_of_not_ge (fun hx => ha ⟨hω.1, hx⟩)).trans (le_abs_self H))
    have hb : ‖X ω‖ ^ 2 ≤ (2 * H) ^ 2 := by
      rw [EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_two]
      linarith only [hu 0 (fun h => hn (.inl h)), hu 1 (fun h => hn (.inr h)), sq_nonneg H]
    exact hω.2.not_ge (le_of_sq_le_sq hb (by positivity))
  exact (measureReal_mono hh).trans ((measureReal_union_le _ _).trans
    ((add_le_add (hi 0) (hi 1)).trans_eq (by ring)))

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c t n D W ε p : ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {s : WhiteNoiseConfig (Pt 2) → ℕ}
  {A : Set (WhiteNoiseConfig (Pt 2))}

theorem crossing_rotation (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c)
    (hn : 0 < n) (ht : n / 3 ≤ t) (ht' : t ≤ n / 2) (hl : 2 ≤ t)
    (hD : 1 ≤ D) (hd : D ≤ turnSlope a b ^ 2 * n) (hW : W ≤ D)
    (hε : 0 ≤ ε) (he : ε ≤ D)
    (hxy : ∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁)
    (hnear : ∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)))
    (hal : ∀ ν ∈ A, Aligned (Γ (s ν)) W c (a / (8 * b)))
    (hvar : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤
      p ^ 2 * D ^ 2) :
    μ.real {ν ∈ A | 8 * turnFactor a b c * √(n * D) < displacement (Γ (s ν)) t} ≤
      8 * p ^ 2 := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let X := fun ν => Pt.tr (crossingPoint Pt.lon (Γ (s ν)) t)
  let H := 4 * turnFactor a b c * √(n * D)
  have hK := turnFactor_one a b c
  have hH : 0 ≤ H := by unfold H; positivity
  have hB := ha.trans_le ((hb 0).1.trans (hb 0).2)
  rw [show 8 * turnFactor a b c * √(n * D) = 2 * H by unfold H; ring,
    show 8 * p ^ 2 = 4 * (2 * p ^ 2) by ring]
  refine four_signed_coordinates (P := μ) (E := A) hH X ?_
  intro i z hz
  obtain ⟨g, h, hchoice⟩ := turn_shortcut ha hB hc hn ht ht' hl hD hd hW i hz
  refine motion_deviation (g := g) (h := h) (t := t) hμ hrad hs hσ ha hb hxy hnear ?_
    hε he (zero_lt_one.trans_le hD) hvar
  intro ν hν
  exact hchoice _ (hxy _).1 (hxy _).2 (hal ν hν.1) hν.2

end FPP3
