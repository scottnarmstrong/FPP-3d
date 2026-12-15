module

public import FPP3.Prism.ColumnLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Perturbation of the signed column difference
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
variable {F F' : ℝ → ℕ × ℕ × ℕ → ℝ}

theorem signedColumn_sub (n : ℝ) (J : ℕ) (F F' : ℝ → ℕ × ℕ × ℕ → ℝ) :
    signedColumn n J (fun v x => F v x - F' v x) =
      signedColumn n J F - signedColumn n J F' := by
  simp only [signedColumn,Finset.sum_sub_distrib]
  ring

theorem signedColumn_compare (h : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
      |∑ x ∈ strictEntries n J, (F v x - F' v x)| ≤ B) :
    |signedColumn n J F - signedColumn n J F'| ≤ 2*B := by
  have h₁ := h (v := 1) le_rfl (by decide)
  have h₂ := h (v := 2) (by decide) (by decide)
  have h₃ := h (v := 3) (by decide) le_rfl
  norm_num only [Nat.cast_one] at h₁ h₂ h₃
  rw [← signedColumn_sub,signedColumn]
  apply abs_le.mpr
  rw [abs_le] at h₁ h₂ h₃
  constructor <;> linarith only [h₁.1,h₁.2,h₂.1,h₂.2,h₃.1,h₃.2]

theorem signedColumn_compare_abs
    (h : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 → (∑ x ∈ arrayEntries n J, |F v x - F' v x|) ≤ B) :
    |signedColumn n J F - signedColumn n J F'| ≤ 2*B := by
  refine signedColumn_compare fun hv hv' => ?_
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    ((strictEntries_cost (fun _ => abs_nonneg _) n J).trans (h hv hv'))

theorem freshLoss_compare (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (h : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
      (∑ x ∈ arrayEntries n J, |tripActual μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (v*entryRadius n x) (entryRadius n x) -
      tripFresh μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (v*entryRadius n x) (entryRadius n x)|) ≤ arrayVolume n * ε) :
    |signedColumn n J (freshLoss μ f σ a b l n B U Γ sel τ) - arrayVolume n * cosineDefect μ f σ a b l n B U Γ sel τ J| ≤ 2*(arrayVolume n * ε) := by
  rw [← observedColumn_eq hn hK]
  refine signedColumn_compare_abs fun hv hv' => ?_
  simp only [freshLoss_sub_observed]
  exact h hv hv'

end FPP3
