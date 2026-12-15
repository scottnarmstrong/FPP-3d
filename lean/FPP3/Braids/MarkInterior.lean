module

public import FPP3.Braids.PriceSlice
public import FPP3.Braids.WorldInterior
public import FPP3.Braids.RecordStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalized observation windows for the coarse stability test
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}


def testStart (r : ℚ) (y : MarkCenter) := localTime r (centerTime r y) (markStart r y)
def testStop (r : ℚ) (y : MarkCenter) := localTime r (centerTime r y) (markStop r y)

noncomputable def testPoint (ν : ProbabilityMeasure RationalField) (r : ℚ) (y : MarkCenter) :=
  centerPosition (localWidth ν r) y

noncomputable def testField (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (y : MarkCenter) := localField ν hr (centerTime r y) (testPoint ν r y)

noncomputable def testPrices (ν : ProbabilityMeasure RationalField)
    (ℓ : ℝ) (p : BraidSpace) (r : ℚ) (y : MarkCenter) :=
  priceSlice ℓ p (markStart r y) (markStop r y)
    (testPoint ν r y) (localWidth ν r) (localGauge ν r)

@[instance_reducible]
def testInterior (ν : ProbabilityMeasure RationalField) (r : ℚ) (D : ℝ) (y : MarkCenter) :=
  interiorInfo (markStart r y) (markStop r y) (closedBall (testPoint ν r y) (D*localWidth ν r))

theorem test_order (hr : 0 < r) (hy : centerValid r y₀) :
    testStart r y₀ < testStop r y₀ :=
  localTime_strict hr _ (mark_order hr hy)

theorem test_duration (hr : 0 < r) (hy : centerValid r y₀) :
    (testStop r y₀:ℝ)-testStart r y₀ ∈ Icc (12:ℝ) 24 := by
  have he : centerTime r y₀ ≤ markStop r y₀ :=
    le_min hy.2 (by linarith only [hr])
  have hl : 12 ≤ testStop r y₀-testStart r y₀ := by
    rw [testStop,testStart,localTime_sub,le_div_iff₀ hr,markStart_eq hy]
    linarith only [he]
  have hu : testStop r y₀-testStart r y₀ ≤ 24 := by
    rw [testStop,testStart,localTime_sub,div_le_iff₀ hr]
    exact_mod_cast mark_duration r y₀
  exact ⟨by exact_mod_cast hl,by exact_mod_cast hu⟩

theorem testField_interior (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (D : ℝ)
    (y : MarkCenter) :
    @Measurable _ _ (testInterior ν r D y)
      (interiorInfo (testStart r y) (testStop r y) (closedBall 0 D)) (testField ν hr y) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have he (a : ℚ) :
      (r:ℝ)*(localTime r (centerTime r y) a:ℝ) + (centerTime r y:ℝ) = a := by
    exact_mod_cast worldTime_local hr (centerTime r y) a
  exact localField_interior hr hW (localGauge_pos hν hp hr') (he _).ge (he _).le
    (worldPoint_ball hW _ le_rfl)

theorem test_independent (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (hD : D < H^3) (y : MarkCenter) :
    Indep (testInterior ν r D y) (markExterior r (localWidth ν r) H y)
      (ν : Measure RationalField) := by
  have hw := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) hr'
  obtain ⟨η,hη,hh⟩ := concentric_separation (mul_lt_mul_of_pos_right hD hw) (testPoint ν r y)
  exact interior_independence hν.1.2.2.2.1 hν.1.1.2.2.2.2.2.1 hν.1.2.1
    _ _ hη hh isOpen_ball.isClosed_compl

end FPP3
