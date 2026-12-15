module

public import FPP3.Prism.ColumnTestEntry
public import FPP3.Prism.ColumnProjectionBounds
public import FPP3.Prism.CosineDifferenceBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cosine remainder before and after selecting the crossing record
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
variable {d' : CrossingRecord (recordExtent n) (recordExtent n)} {w : WhiteNoiseConfig (Pt 2)}


noncomputable def entryStrip (l n ψ β : ℝ) (x : ℕ × ℕ × ℕ) : Finset (BoxGrid M) :=
  ageStrip (boxPoint l) (entryPlane n x) (ψ*entryRadius n x) (β*entryRadius n x)

noncomputable def entryIncrement (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ) :
    CrossingRecord (recordExtent n) (recordExtent n) → WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ :=
  profileIncrement U (boxPoint l) (exposureVariance x.2.1) (ψ*entryRadius n x)
    (β*entryRadius n x) (entryRadius n x) f σ Q δ W c u (entryPlane n x)

noncomputable def entryLinear (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ) :
    CrossingRecord (recordExtent n) (recordExtent n) → WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ :=
  profileLinear U (boxPoint l) (exposureVariance x.2.1) (ψ*entryRadius n x)
    (β*entryRadius n x) (entryRadius n x) f σ Q δ W c u (entryPlane n x)

noncomputable def entryRemainder (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ)
    (ψ β : ℝ) (x : ℕ × ℕ × ℕ) :
    CrossingRecord (recordExtent n) (recordExtent n) → WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ :=
  profileRemainder U (boxPoint l) (exposureVariance x.2.1) (ψ*entryRadius n x)
    (β*entryRadius n x) (entryRadius n x) f σ Q δ W c u (entryPlane n x)

noncomputable def entryCosineDifference (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ)
    (ψ β τ : ℝ) (x : ℕ × ℕ × ℕ)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (y : BoxGrid M → ℝ) : ℝ :=
  cosineDifference τ (entryLinear U l f σ Q δ W c u n ψ β x d' w y)
    (entryRemainder U l f σ Q δ W c u n ψ β x d' w y)

theorem entryCosineDifference_eq (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (y : BoxGrid M → ℝ) :
    entryCosineDifference U l f σ Q δ W c u n ψ β τ x d' w y =
      cosineTest τ (entryIncrement U l f σ Q δ W c u n ψ β x d' w y) -
      cosineTest τ (entryLinear U l f σ Q δ W c u n ψ β x d' w y) := by
  unfold entryCosineDifference cosineDifference
  congr 2
  exact add_sub_cancel _ _

theorem regional_entryCosineDifference (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) :
    Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))]
      (Function.uncurry (entryCosineDifference U l f σ Q δ W c u n ψ β τ x d')) := by
  have ha' := regional_profileLinear hf hσ ha hb (cellFamily_support_one hU hl)
    (exposureVariance x.2.1) (ψ*entryRadius n x) (β*entryRadius n x) (entryRadius n x)
    Q δ W c u (entryPlane n x) d'
  have hn := regional_profileRemainder hf hσ ha hb (cellFamily_support_one hU hl)
    (exposureVariance x.2.1) (ψ*entryRadius n x) (β*entryRadius n x) (entryRadius n x)
    Q δ W c u (entryPlane n x) d'
  have hc : Continuous (cosineTest τ) := by unfold cosineTest; fun_prop
  exact (hc.measurable.comp (ha'.add hn)).sub (hc.measurable.comp ha')

theorem recordProfile_entryCosineDifference :
    recordProfile U l f σ u n Γ sel (entryCosineDifference U l f σ Q δ W c u n ψ β τ) x =
      fun z y => cosineDifference τ (columnLinear U l f σ Q δ W c u n Γ sel ψ β x z y)
        (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x z y) := rfl

end FPP3
