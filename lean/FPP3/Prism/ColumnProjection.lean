module

public import FPP3.Prism.ColumnMean
public import FPP3.Prism.BlockOrthogonal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear projection of an increment at a selected crossing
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

noncomputable def columnIncrement (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ) :
    (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) → (BoxGrid M → ℝ) → ℝ :=
  selectedProfile U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1)
    (recordAt f σ n u Γ sel (entryPlane n x)) (profileIncrement U (boxPoint l)
      (exposureVariance x.2.1) (ψ*entryRadius n x) (β*entryRadius n x) (entryRadius n x)
      f σ Q δ W c u (entryPlane n x))

noncomputable def columnCoefficient (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : BoxGrid M → ℝ :=
  blockCoefficient (ageStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) (ψ*entryRadius n x) (β*entryRadius n x))
    (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x z)

noncomputable def columnLinear (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : (BoxGrid M → ℝ) → ℝ :=
  normalLinear (columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x z)

noncomputable def columnEnergy (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ)
    (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : ℝ :=
  blockEnergy (ageStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) (ψ*entryRadius n x) (β*entryRadius n x))
    (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x z)

theorem columnCoefficient_sq (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    (∑ i, columnCoefficient U l f σ Q δ W c u n Γ sel ψ β x z i^2) = columnEnergy U l f σ Q δ W c u n Γ sel ψ β x z :=
  blockCoefficient_sq _ _

theorem columnEnergy_nonneg (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : 0 ≤ columnEnergy U l f σ Q δ W c u n Γ sel ψ β x z :=
  blockEnergy_nonneg _ _

theorem columnRemainder_eq (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z =
      blockRemainder (ageStrip (boxPoint l : BoxGrid M → Pt 2) (entryPlane n x) (ψ*entryRadius n x) (β*entryRadius n x)) (columnIncrement U l f σ Q δ W c u n Γ sel ψ β x z) := rfl

theorem columnIncrement_split (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) (y : BoxGrid M → ℝ) :
    columnIncrement U l f σ Q δ W c u n Γ sel ψ β x z y =
      columnLinear U l f σ Q δ W c u n Γ sel ψ β x z y + columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z y := by
  rw [columnRemainder_eq,blockRemainder]
  exact (add_sub_cancel _ _).symm

theorem columnLinear_square (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    (∫ y, (columnLinear U l f σ Q δ W c u n Γ sel ψ β x z y)^2 ∂normalVector (BoxGrid M)) = columnEnergy U l f σ Q δ W c u n Γ sel ψ β x z :=
  blockLinear_square _ _

end FPP3
