module

public import FPP3.Braids.RenewalAgreement
public import FPP3.Braids.MeshMarkRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous agreement of all exterior path actions after renewal
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem renewal_window (ν : ProbabilityMeasure RationalField) (u v : ℝ)
    (hE : IsClosed E) (hst : s < t) (B : ℝ) (hH : 0 ≤ H) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X),
      ∀ w ∈ pathWindow (Icc s t) E B H, ∀ c : ℝ,
        ActionLe X w (Icc s t) s t c ↔ ActionLe Y w (Icc s t) s t c := by
  let L := pathWindow (Icc s t) E B H
  have he (U : countableBasis RationalTrajectory) (q : ℚ) :
      MeasurableSet[exteriorInfo u v E] (actionHit (L ∩ closure U.val) (Icc s t) s t q) :=
    (le_sup_right : spatialActionInfo E ≤ exteriorInfo u v E) _
      (actionHit_spatial hst hH ((pathWindow_compact hE _ _ _).inter_right isClosed_closure)
        inter_subset_left q)
  have hh := nested_ae_all (fun U => nested_ae_all fun q =>
    renewal_same (ν : Measure RationalField) (exteriorInfo_le u v E) (he U q))
  exact hh.mono fun _ hx => hx.mono fun _ hy => simultaneous_actions L (Icc s t) s t hy

theorem renewal_spatial (ν : ProbabilityMeasure RationalField) (u v : ℝ) (hE : IsClosed E) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X),
        SameSpatialActions E X Y := by
  have he (s t : ℚ) (hst : s < t) (n : ℕ) :=
    renewal_window ν u v hE hst n (Nat.cast_nonneg n)
  have hh := nested_ae_all fun s => nested_ae_all fun t =>
    nested_ae_all fun hst => nested_ae_all (he s t hst)
  refine hh.mono fun _ hx => hx.mono fun _ hy => ?_
  intro s t hst B H w hw c
  obtain ⟨n,hn⟩ := exists_nat_ge (max B H)
  exact hy s t hst n w (pathWindow_mono ((le_max_left _ _).trans hn)
    ((le_max_right _ _).trans hn) hw) c

end FPP3
