module

public import FPP3.Slow.SlowLaw
public import FPP3.Braids.FastClone
public import FPP3.Braids.ConfinedLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint occurrence and local lowering under the slow law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}
variable {E E' : Set BraidSpace}
    {I : Type} {l₀ l₁ : I × Bool → ℚ}
    {F : I → Set (RationalTrajectory × RationalTrajectory)}
    {A₀ : I × Bool → RationalTrajectory → ℝ}

theorem SlowBase.clone_comparison [Countable I] (hν : SlowBase ν ρ)
    (hl : ∀ i, l₀ i < l₁ i) (hF : LocalPairConstraints l₀ l₁ F A₀) :
    (ν : Measure RationalField).real (commonHit (disjointHit l₀ l₁ F A₀)) ≤
      ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
        (pairHit l₀ l₁ F A₀) := by
  have hh : commonHit (disjointHit l₀ l₁ F A₀) ≤ᵐ[(ν : Measure RationalField)]
      commonHit (cloneHit l₀ l₁ F A₀) :=
    hν.regular.mono fun _ hX => cloneHit_of_disjoint hl hF hX.2.1 hX.2.1
  have he := hν.pairs (I × ℕ) (cloneTimes l₀) (cloneTimes l₁) (cloneFamily l₀ l₁ F)
    (cloneBudget A₀) (fun _ => hl _) (cloneFamily_separated l₀ l₁ hF.1) (fun _ => hF.2.1 _)
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hh)).trans
    (he.trans (measureReal_mono ((cloneHit_disjoint _ _ _ _).trans (disjointHit_pair _ _ _ _))))

theorem SlowBase.fast_clone (hν : SlowBase ν ρ) (T : Set RationalStep) (B v : ℝ) :
    (ν : Measure RationalField).real (fastDisjointHit T B v) ≤
      ((ν : Measure RationalField).real (fastHit T B v))^2 := by
  have hh := SlowBase.clone_comparison hν (fun i => (cloneIndex T i).property) (fastFamily_local T B v)
  rw [pow_two,← measureReal_prod_prod]
  refine (measureReal_mono ?_).trans (hh.trans (measureReal_mono ?_))
  · rintro X ⟨i,hi,j,hj,w,w',h₁,h₂,hg⟩
    exact ⟨(⟨i,hi⟩,⟨j,hj⟩),(w,w'),⟨⟨h₁.1,h₂.1⟩,hg⟩,h₁.2,h₂.2⟩
  · rintro z ⟨i,w,hw,h₁,h₂⟩
    exact ⟨FastTrack.hit i.1.property ⟨hw.1,h₁⟩,FastTrack.hit i.2.property ⟨hw.2,h₂⟩⟩

theorem SlowBase.confined_lowering (hν : SlowBase ν ρ) (hδ : 0 < δ)
    (hd : ∀ x ∈ E, ∀ y ∈ E', 3*δ < dist x y) (hE : IsClosed E) (hE' : IsClosed E')
    (hab : a < b) (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t)
    (hp : (ν : Measure RationalField) (confinedCrossing E a b x y D) ≠ 0) :
    ∃ (R : ProbabilityMeasure (RationalField × RationalField))
      (κ : Kernel RationalField RationalField),
      IsMarkovKernel κ ∧ (ν : Measure RationalField) ⊗ₘ κ = (R : Measure (RationalField × RationalField)) ∧
      LocalLowering ν (confinedCrossing E a b x y D) s t E' R ∧
      ∀ A, MeasurableSet[exteriorInfo s t E'] A → ∀ B,
        ((((ν : Measure RationalField)[|confinedCrossing E a b x y D])[|A]) B) ≤
          ((ν : Measure RationalField) (confinedCrossing E a b x y D))⁻¹ *
            ((ν : Measure RationalField)[|A]) B := by
  have hm := confinedCrossing_spatial hE hab x y D
  obtain ⟨R,hr⟩ := local_lowering hν.associated hν.independent hν.spatial hδ hd hE'
    hm (windowHit_restrict hs ht E (confinedPaths E a b x y) D)
    (windowHit_lower _ _ _ _ _) hp
  exact ⟨R,_,inferInstanceAs (IsMarkovKernel (R : Measure (RationalField × RationalField)).condKernel),
    hr.1.kernel,hr,fun _ hA => hr.exterior_density hA (spatialActionInfo_le E _ hm)⟩

end FPP3
