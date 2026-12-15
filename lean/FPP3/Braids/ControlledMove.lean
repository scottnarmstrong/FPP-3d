module

public import FPP3.Braids.MarkMove
public import FPP3.Braids.MeshMarkRenewal
public import FPP3.Braids.MarkEdge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From a regular renewal to a probability of a joint mark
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


def ControlledMove (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (H ε ζ L : ℝ) (t : ℚ) (z : BraidSpace) (X Y Z : RationalField) : Prop :=
  MarkMove ν hr H ε ζ (markCenter r (localWidth ν r) t z) X Y Z ∧
  LocalCorrection (localField ν hr t z X) r L ∧ LocalCorrection (localField ν hr t z Y) r L

theorem MarkSuccess.controlled
    (hs : MarkSuccess ν hr H ε ζ c (markCenter r (localWidth ν r) t z) X)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hl : LocalCertified ν t z κ L₀ k X)
    (he : κ k = markRenewal ν r (localWidth ν r) H (markCenter r (localWidth ν r) t z))
    (hD : MeasurableSet S₀)
    (h : ∀ Y Z, ControlledMove ν hr H ε ζ L₀ t z X Y Z → Z ∈ S₀) :
    c ≤ (κ k X).real S₀ := by
  obtain ⟨hl,hu⟩ := hl
  rw [he] at hu ⊢
  refine hs _ S₀ hu hD ?_
  intro Y Z hy hm
  have hh : LocalControl ν t z L₀ k Y := not_not.mp hy
  exact h Y Z ⟨hm,(hl r hr hk).2,(hh r hr hk).2⟩

theorem MarkSuccess.joint
    (hs : MarkSuccess ν hr H ε ζ c (markCenter r (localWidth ν r) t z) X)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hl : LocalCertified ν t z κ L₀ k X)
    (he : κ k = markRenewal ν r (localWidth ν r) H (markCenter r (localWidth ν r) t z))
    (hℓ : 1 ≤ ℓ) (hD : MeasurableSet S₀)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (h : ∀ Y Z, ControlledMove ν hr H ε ζ L₀ t z X Y Z →
      Z ∈ S₀ ∧ MarkedMeeting Z ℓ p₀ q₀ K B r (localWidth ν r)
        (markCenter r (localWidth ν r) t z)) :
    X ∈ probableJoint ν ℓ p₀ q₀ K B r (localWidth ν r) H c S₀
      (markCenter r (localWidth ν r) t z) := by
  let y := markCenter r (localWidth ν r) t z
  have hh := hs.controlled hk hl he (hD.inter (measurableSet_measuredMeeting ℓ p₀ q₀ K B r
    (localWidth ν r) y)) (by
      intro Y Z hm
      obtain ⟨hd,hg⟩ := h Y Z hm
      have hz := hm.1.2.1
      exact ⟨hd,(measuredMeeting_iff hz.1 hz.2 hℓ hr).mpr ⟨hy,hg⟩⟩)
  rw [he] at hh
  exact hh

theorem MarkSuccess.single
    (hs : MarkSuccess ν hr H ε ζ c (markCenter r (localWidth ν r) t z) X)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hl : LocalCertified ν t z κ L₀ k X)
    (he : κ k = markRenewal ν r (localWidth ν r) H (markCenter r (localWidth ν r) t z))
    (hℓ : 1 ≤ ℓ) (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (h : ∀ Y Z, ControlledMove ν hr H ε ζ L₀ t z X Y Z →
      MarkedMeeting Z ℓ p₀ q₀ K B r (localWidth ν r) (markCenter r (localWidth ν r) t z)) :
    X ∈ probableMark ν ℓ p₀ q₀ K B r (localWidth ν r) H c
      (markCenter r (localWidth ν r) t z) := by
  have hh := hs.joint hk hl he hℓ MeasurableSet.univ hy (fun Y Z hm =>
    ⟨mem_univ _,h Y Z hm⟩)
  rwa [probableJoint,univ_inter] at hh

end FPP3
