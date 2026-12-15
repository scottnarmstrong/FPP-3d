module

public import FPP3.Prism.SelectedTest
public import FPP3.Prism.TestEnergySum
public import FPP3.Prism.ArrayEntries
public import FPP3.Prism.PrefixCharges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Actual error and fresh test at each plane and dyadic radius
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
variable {X : Finset (ℕ × ℕ × ℕ)} {F : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ}


noncomputable def entrySchedule {ι : Type*} [Fintype ι] (C : ι → Pt 2) (n : ℝ)
    (x : ℕ × ℕ × ℕ) : ℕ → Set ι :=
  windowSchedule C (entryPlane n x) n x.2.2 x.2.1 0

noncomputable def recordProfile (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (F : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ) (x : ℕ × ℕ × ℕ) :
    (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) → (BoxGrid M → ℝ) → ℝ :=
  selectedProfile U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1)
    (recordAt f σ n u Γ sel (entryPlane n x)) (F x)

noncomputable def recordGap (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (F : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  ∫ z, exposureTest U (boxPoint l) (entryPlane n x+10) (exposureVariance x.2.1)
    (F x (recordAt f σ n u Γ sel (entryPlane n x) z.1)) z ∂μ.prod (normalVector (BoxGrid M))

theorem recordGap_le (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hF : ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (F x d)))
    (hL : 0 ≤ L) (hLip : ∀ d w, NestedLip L (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x) (F x d w))
    (hB : ∀ d w y, |F x d w y| ≤ B)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    |recordGap μ U l f σ u n Γ sel F x| ≤
      prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1 / θ +
      2*θ*(∫ z, testEnergy (entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x)
        (recordProfile U l f σ u n Γ sel F x z) ∂μ.prod (normalVector (BoxGrid M))) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel (entryPlane n x) w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact selected_nested_gap hμ (cellFamily_orthogonal hU)
    (cut_observed (cellFamily_support_one hU hl) (le_refl (entryPlane n x+10)) (exposureVariance x.2.1))
    hy hF hL hLip hB hθ hs

end FPP3
