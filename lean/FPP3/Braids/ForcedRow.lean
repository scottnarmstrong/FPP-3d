module

public import FPP3.Braids.ForcedMark
public import FPP3.Braids.RowLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A certified active radius has the conditional mark probability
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


def ReadyRadius (ν : ProbabilityMeasure RationalField) (n : ℕ) (r₀ : ℕ → ℚ)
    (H₀ : ℕ → ℝ) (ε ζ θ L M ℓ : ℝ) (p : BraidSpace)
    (j : ℕ) (o : MeshSite ν (1/5) n) (X : RationalField) : Prop :=
  let r := r₀ j
  let t := meshSiteTime o
  let z := meshSitePoint o
  let y := meshCenter ν r o
  0 < r ∧ (r:ℝ) ≤ 1 ∧ H₀ j ≤ M ∧ MarkLevel L (H₀ j) ε ζ θ ∧
  centerValid r y ∧ LocalCertified ν t z (meshRenewal ν n r₀ H₀ o) L j X ∧
  localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) ∧
  ∃ D V, D ≤ localWidth ν r ∧ V ≤ localGauge ν r ∧ RivalPrefixes X ℓ 0 p t z D V

theorem RowLowering.force (h : RowLowering ν n S r₀ H₀ ε ζ c L₀ X)
    (hν : MomentLimit ν) (hx : TypicalField X) (hL : 0 ≤ L₀) (hℓ : 1 ≤ ℓ)
    (hk : k ∈ S)
    (hrd : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o₀ X)
    (hm : MeasurableSet G)
    (hg : ∀ Y Z, ∀ hr : 0 < r₀ k, ControlledMove ν hr (H₀ k) ε ζ L₀
      (meshSiteTime o₀) (meshSitePoint o₀) X Y Z → Z ∈ G) :
    X ∈ probableJoint ν ℓ 0 p₀ (closeSlack ν θ r₀ H₀ k) (markingRadius L₀ M)
      (r₀ k) (localWidth ν (r₀ k)) (H₀ k) c G (meshCenter ν (r₀ k) o₀) := by
  obtain ⟨hr,hr',hM,hl,hy,hc,hv,D,V,hD,hV,hw⟩ := hrd
  refine h k hk hr o₀ hy hc _ (hm.inter (measurableSet_measuredMeeting _ _ _ _ _ _ _ _)) ?_
  intro Y Z hf
  have ht : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  exact ⟨hg Y Z hr hf,(measuredMeeting_iff hf.1.2.1.1 hf.1.2.1.2 hℓ hr).mpr
    ⟨hy,hf.marked hν hr' hL ht hl hM hy hx hℓ hv hw hV hD⟩⟩

theorem RowLowering.mark (h : RowLowering ν n S r₀ H₀ ε ζ c L₀ X)
    (hν : MomentLimit ν) (hx : TypicalField X) (hL : 0 ≤ L₀) (hℓ : 1 ≤ ℓ)
    (hk : k ∈ S)
    (hrd : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o₀ X) :
    X ∈ rowMarks ν ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀) k
      (meshCenter ν (r₀ k) o₀) := by
  have hh := h.force hν hx hL hℓ hk hrd MeasurableSet.univ (fun _ _ _ _ => mem_univ _)
  rwa [probableJoint,univ_inter] at hh

end FPP3
