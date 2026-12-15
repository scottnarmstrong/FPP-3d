module

public import FPP3.Prism.EntryCosineActual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cosine transfer across a full column of price increments
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem subpower_cosine_gap (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hU : ∀ M, CellFamily s H I (U M)) (hs : s ≤ 1)
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hxy : ∀ j l, (Γ j l).toFun 0 = 0 ∧ (Γ j l).toFun 1 = n j • e₁)
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν)))
    (hτ : 0 < τ) (hε : 0 < ε) :
    ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {r v : ℕ}, 1 ≤ v → v ≤ r → r ≤ 4 →
        (∑ x ∈ arrayEntries (n j) J, |entryCosineGap μ (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) v r τ x|) ≤ arrayVolume (n j) * ε := by
  have hh := half_pos hε
  filter_upwards [subpower_cosine_difference hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear hτ hh,
    subpower_leading_cosine hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear hτ hh] with j h₁ h₂
  intro V B J r v hv hv' hr
  exact entryCosineGap_sum hμ (hU _) hs hf hσ.continuous ha hb (hm j)
    (h₁ hv hv' hr) (h₂ hv hv' hr)

theorem subpower_cosine_transfer (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hU : ∀ M, CellFamily s H I (U M)) (hs : s ≤ 1)
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hxy : ∀ j l, (Γ j l).toFun 0 = 0 ∧ (Γ j l).toFun 1 = n j • e₁)
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν)))
    (hτ : 0 < τ) (hε : 0 < ε) :
    ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
        (∑ x ∈ arrayEntries (n j) J, |tripActual μ (cosineTest τ) (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) x.1 x.2.1 (v*entryRadius (n j) x) (entryRadius (n j) x) -
      tripFresh μ (cosineTest τ) (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) x.1 x.2.1 (v*entryRadius (n j) x) (entryRadius (n j) x)|) ≤ arrayVolume (n j) * ε := by
  filter_upwards [subpower_cosine_gap hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear hτ hε] with j hh
  intro V B J v hv hv'
  have he := hh (r := v+1) hv (by omega) (by omega)
  rw [Nat.cast_add,Nat.cast_one] at he
  refine le_trans (le_of_eq ?_) he
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [entryCosineGap_actual hμ (hU _) hs hf hσ.continuous ha hb (hm j) (Nat.cast_nonneg v)]

end FPP3
