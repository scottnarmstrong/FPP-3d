module

public import FPP3.Braids.CoarseAlarm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Free paths compete with every segment priced at its two faces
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
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}


noncomputable def faceCost (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a b : ℚ)
    (w : RationalTrajectory) := arrivalPrice X ℓ p a (w a) + departurePrice X b (w b)

theorem faceCost_lower (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (p : BraidSpace)
    (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) (hw : ActionLe X w (Icc a b) a b C) :
    freeMinimum X ℓ p ≤ C + faceCost X ℓ p a b w := by
  refine (freeMinimum_le_through hx.1.1 hx.1.2.1 hx.2 hℓ p (w a)
    (show a ∈ Icc (0:ℚ) 1 from ⟨ha,hab.trans hb⟩)).trans ?_
  unfold throughPrice faceCost
  linarith only [departurePrice_extend hx.1.1 hx.1.2.1 hab hb hw]

theorem FreeNear.faceCost (hw : FreeNear X ℓ p₀ V w) (hx : TypicalField X)
    (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    ∃ C : ℝ, ActionLe X w (Icc a b) a b C ∧
      C + faceCost X ℓ p₀ a b w ≤ freeMinimum X ℓ p₀ + V := by
  have hh := (freeNear_iff_action hx.1.1 hx.2 hℓ).mp hw
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ha (hab.trans hb) hh
  obtain ⟨f,g,hf,hg,hfg⟩ := actionLe_split hab hb he
  refine ⟨f,hf,?_⟩
  unfold FPP3.faceCost
  linarith only [hde,hfg,arrivalPrice_competitor hx.1.2.1 (zero_le_one.trans hℓ) p₀ ha hd,
    departurePrice_competitor hx.1.2.1 hb hg]

theorem priceSlice_action (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (a b r t : ℚ)
    (W Q : ℝ) (p z : BraidSpace) (w : RationalTrajectory) :
    endpointPrice (localTime r t a) (localTime r t b) (priceSlice ℓ p a b z W Q X) w =
      faceCost X ℓ p a b (worldTrack W r t z w) / Q :=
  priceSlice_eq hx.1.2.1 (zero_le_one.trans hℓ) p z a b W Q _

end FPP3
