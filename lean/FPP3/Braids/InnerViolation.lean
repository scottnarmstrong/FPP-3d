module

public import FPP3.Braids.MatchingLaw
public import FPP3.Braids.ObservedBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recording a failed confinement under a small correction in the inner cylinder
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}


def innerOrdinary (s t : ℚ) (z : BraidSpace) (W T : ℝ) :=
  errorWithin s t (closedBall z W) (fun _ _ => T/16)

theorem innerOrdinary_iff :
    X ∈ innerOrdinary s t z W T ↔ CylinderError X s t z W (T/16) := by
  constructor
  · intro h a b ha hab hb x y hx hy
    exact h a b ha hab hb x (mem_closedBall.mpr hx) y (mem_closedBall.mpr hy)
  intro h a b ha hab hb x hx y hy
  exact h a b ha hab hb x y (mem_closedBall.mp hx) (mem_closedBall.mp hy)

theorem innerOrdinary_measurable (s t : ℚ) (z : BraidSpace) (W T : ℝ) :
    MeasurableSet (innerOrdinary s t z W T) :=
  (errorWithin_closed _ _ _ _).measurableSet

def innerViolation (ℓ : ℝ) (p : BraidSpace) (s t : ℚ) (z : BraidSpace) (W R T : ℝ) :=
  innerOrdinary s t z W T ∩ ⋃ i, measuredOutlier ℓ (familyCenter p i) (T/2) s z R

theorem innerViolation_measurable (ℓ : ℝ) (p : BraidSpace) (s t : ℚ) (z : BraidSpace)
    (W R T : ℝ) : MeasurableSet (innerViolation ℓ p s t z W R T) :=
  (innerOrdinary_measurable _ _ _ _ _).inter
    (MeasurableSet.iUnion fun _ => measurableSet_measuredOutlier _ _ _ _ _ _)

theorem innerViolation_iff (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hs : s ∈ Icc (0:ℚ) 1) :
    X ∉ innerViolation ℓ p₁ s t z W R T ↔
      X ∈ innerOrdinary s t z W T →
      ∀ i, CutWindow X ℓ (familyCenter p₁ i) s (closedBall z R) (T/2) := by
  simp only [innerViolation,mem_inter_iff,mem_iUnion,not_and,not_exists]
  exact forall_congr' fun _ => forall_congr' fun i =>
    (measuredOutlier_iff hx.1 hx.2 hℓ hs).trans
      (forall_congr' fun _ => forall_congr' fun _ => mem_closedBall.symm)

theorem WindowMatch.safe (h : WindowMatch X Y ℓ p₁ s z R T π₀)
    (ha : CylinderAgreement Y Z₁ s t z W) (hy : TypicalField Y) (hz : TypicalField Z₁)
    (hℓ : 1 ≤ ℓ) (hs : s ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (hT : 0 ≤ T)
    (he : Y ∈ innerOrdinary s t z W T) :
    Z₁ ∉ innerViolation ℓ p₁ s t z W R T := by
  rw [innerViolation_iff hz hℓ hs]
  intro hf i w hw
  have hm : 0 ≤ T/16 := by positivity
  have hu := innerOrdinary_iff.mp he
  have hv := innerOrdinary_iff.mp hf
  have h₁ := ha.error_transfer hm (geodesicsIn_univ _ _ _ _ _) hu hv
  have h₂ := ha.symm.error_transfer hm (geodesicsIn_univ _ _ _ _ _) hv hu
  obtain ⟨v,hv',hh⟩ := h₂.near h₁ hz hy hℓ hw (by linarith only [hT] : T/2 +
      (T/16+T/16)+(T/16+T/16) ≤ T)
  rw [← hv'.outside hs (Or.inl le_rfl)]
  exact closedBall_subset_closedBall (by linarith only [hR] : R/2 ≤ R) (h.2 i v hh)

end FPP3
