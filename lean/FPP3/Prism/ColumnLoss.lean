module

public import FPP3.Prism.StrictEntries
public import FPP3.Prism.ArrayTransport
public import FPP3.Prism.SubpowerCosineGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh and observed column deficits
-/

@[expose] public section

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

noncomputable def signedColumn (n : ℝ) (J : ℕ) (F : ℝ → ℕ × ℕ × ℕ → ℝ) : ℝ :=
  (∑ x ∈ strictEntries n J, F 1 x) -
    ((∑ x ∈ strictEntries n J, F 2 x) + (∑ x ∈ strictEntries n J, F 3 x))/2

noncomputable def freshLoss (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b l n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (τ : ℝ) (β : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  tripFresh μ (fun z => z^2) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x) -
    tripFresh μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x)

noncomputable def observedLoss (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b l n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (τ : ℝ) (β : ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  tripFresh μ (fun z => z^2) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x) -
    tripActual μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x)

theorem freshLoss_sub_observed :
    freshLoss μ f σ a b l n B U Γ sel τ β x - observedLoss μ f σ a b l n B U Γ sel τ β x =
      tripActual μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x) -
      tripFresh μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x) := by
  unfold freshLoss observedLoss
  ring

theorem observedLoss_eq (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (a b l B : ℝ) (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (τ : ℝ) (J : ℕ) (z : Fin 3) :
    (∑ x ∈ strictEntries n J, observedLoss μ f σ a b l n B U Γ sel τ (1+(z.val:ℝ)) x) =
      arrayVolume n * testDefect J (arraySquares μ f σ a b l n B U Γ sel) (arrayTests μ f σ a b l n B U Γ sel τ) 0 z := by
  rw [sum_strictEntries hn hK]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [observedLoss,rowAverage_sub,Pi.zero_apply,sub_zero]
  rfl

theorem observedColumn_eq (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) :
    signedColumn n J (observedLoss μ f σ a b l n B U Γ sel τ) = arrayVolume n * cosineDefect μ f σ a b l n B U Γ sel τ J := by
  have hh := observedLoss_eq hn hK μ f σ a b l B U Γ sel τ J
  have h0 := hh 0
  have h1 := hh 1
  have h2 := hh 2
  norm_num only [Fin.val_zero,Fin.val_one,Nat.cast_zero,Nat.cast_one,add_zero] at h0 h1
  have ht : 1+(((2 : Fin 3).val):ℝ) = 3 := by norm_num
  rw [ht] at h2
  rw [signedColumn,h0,h1,h2]
  unfold cosineDefect
  ring

end FPP3
