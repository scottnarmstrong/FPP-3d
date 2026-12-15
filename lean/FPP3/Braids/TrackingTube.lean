module

public import FPP3.Braids.TrackingPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tracking a prescribed price at each anchor of one tube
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}


def TubePrice (X : RationalField) (φ : ℚ → BraidSpace) (J : ℝ)
    (a c₀ : ℚ) (T D : ℝ) : Prop :=
  TracksPrice (TubeTravel X φ J a c₀ (φ a) (φ c₀)) T D

def TracksTube (X : RationalField) (φ : ℚ → BraidSpace) (J : ℝ)
    (a c₀ b r : ℚ) (P Q T D : ℝ) : Prop :=
  TubeProjection X φ J a c₀ b r P Q ∧ TubePrice X φ J a c₀ T D

theorem TracksTube.initial (h : TubeInside φ J a b E) (hc : BandPrice X a b E r P₀ Q)
    (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hJ : 0 ≤ J) (hD : 0 ≤ D) :
    TracksTube X φ J a a b r P₀ Q 0 D := by
  refine ⟨TubeProjection.initial h hc hp hQ hJ,?_,?_⟩
  · exact (tubeTravel_self _ _ hJ _).raise (by linarith only [hD])
  rintro C ⟨w,_,_,_,hw⟩
  exact (sub_nonpos.mpr hD).trans (action_self_nonneg hw)

theorem strengthEvent_iff (h : X ∈ strengthEvent A v₀) : X ∈ A ↔ v₀ = true := by
  cases v₀
  · exact iff_of_false h Bool.false_ne_true
  exact iff_of_true h rfl

theorem TracksTube.advance (h : TracksTube X φ J a c₀ b r P₀ Q T₀ (2*B₁ false*Q))
    (hu : TubeUnits r W Q P₀ R J) (ho : BoxOutcome X Y t r z W Q R (H₁ v₀) (B₁ v₀))
    (hs : AnchorStep φ c₀ c₁ r W t z) (hr : BoxRepair Y t r z W R)
    (hb : TubeBridges X φ J c₀ c₁ t r z W P₀ Q) (hB : TwoStrengths P₀ H₁ B₁)
    (hi : TubeInside φ J t b E) (hc : BandPrice X t b E r P₀ Q)
    (ha : a ≤ c₀) (he : c₁ ≤ b)
    (ht : TrackingStep Q B₁ T₀ T₁) (hv : X ∈ strengthEvent (tubeTest φ J a c₀ T₀) v₀) :
    TracksTube Y φ J a c₁ b r P₀ Q T₁ (2*B₁ false*Q) := by
  obtain ⟨hp,h₁,h₂,h₃,_⟩ := hB.bounds v₀
  have hh := hs.order hu.1
  refine ⟨h.1.advance hu ho hs hb (h₁.trans h₂) hi hc ha,
    hB.advance (v₀:=v₀) hu.range.2.1 ht (fun _ _ h₀ hc' => hc'.raise h₀) ?_ ?_ ?_
      (fun _ _ h₀ hc' => hc'.raise h₀) h.2⟩
  · intro C hC
    exact (hC.lower ho.1).join (ho.gain hu hs hb) ho.2.1.2.2.2.1.1 ha hh.2.2.2.le le_rfl
  · exact fun _ hC => h.1.back hu ho hs hr (by linarith only [hp,h₁,h₂,h₃]) hi hc ha he hC
  exact (tubeTest_iff ho.2.1.2.2.1.2.1 ha).symm.trans (strengthEvent_iff hv)

end FPP3
