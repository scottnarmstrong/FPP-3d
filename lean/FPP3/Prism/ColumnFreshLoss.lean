module

public import FPP3.Prism.ColumnLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh cosine deficit expressed in the innovation coordinates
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

noncomputable def meanCosine {ι : Type*} [Fintype ι] {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (F : Ω → (ι → ℝ) → ℝ) (τ : ℝ) : ℝ :=
  ∫ w, ∫ y, cosineTest τ (F w y) ∂normalVector ι ∂P

theorem tripFresh_column (hU : OrthoTests U) (φ : ℝ → ℝ) :
    tripFresh μ φ U l f σ Q δ W c u n Γ sel x.1 x.2.1 (β*entryRadius n x) (entryRadius n x) =
      ∫ z, ∫ y, φ (columnIncrement U l f σ Q δ W c u n Γ sel β (β+1) x z y) ∂normalVector (BoxGrid M) ∂(μ.prod (normalVector (BoxGrid M))) := by
  dsimp only [tripFresh,freshChangeMean,columnIncrement,selectedProfile]
  simp_rw [profileIncrement_fresh hU (boxPoint l)
    (exposureVariance_bounds x.2.1).1.le (exposureVariance_bounds x.2.1).2]
  rw [show (β+1)*entryRadius n x = β*entryRadius n x + entryRadius n x by ring]
  rfl

theorem freshLoss_column (hU : OrthoTests U) :
    freshLoss μ f σ a b l n B U Γ sel τ β x =
      freshPower (μ.prod (normalVector (BoxGrid M))) (columnIncrement U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel β (β+1) x) 2 -
      meanCosine (μ.prod (normalVector (BoxGrid M))) (columnIncrement U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel β (β+1) x) τ := by
  rw [freshLoss,tripFresh_column hU,tripFresh_column hU]
  rfl

end FPP3
