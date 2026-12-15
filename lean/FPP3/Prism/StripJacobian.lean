module

public import FPP3.Prism.DivergencePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Directional regularity and contraction of the strip Jacobian
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}


def StripDensity (α : ℝ) (J : Finset ι) (m : (ι → ℝ) → ℝ) (dm : (ι → ℝ) → ι → ℝ) : Prop :=
  BoundedTest m ∧ ∀ i ∈ J,
    DirectionalTest (observationDirection α i) m (fun x => dm x i)

def StripJacobian (α : ℝ) (J : Finset ι) (g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) : Prop :=
  (∀ i ∈ J, ∀ j ∈ J, DirectionalTest (observationDirection α i)
    (fun x => g x j) (fun x => dg x i j)) ∧
  ∀ i ∈ J, ∀ j ∈ J, ∃ H, DirectionalTest (observationDirection α i) (fun x => dg x j j) H ∧
    DirectionalTest (observationDirection α j) (fun x => dg x i j) H

noncomputable def stripNormSq (J : Finset ι) (v : ι → ℝ) : ℝ :=
  ∑ i ∈ J, v i^2

noncomputable def stripJacobianSq (J : Finset ι) (dg : (ι → ℝ) → ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i ∈ J, ∑ j ∈ J, dg x i j^2

noncomputable def stripMixed (J : Finset ι) (m : (ι → ℝ) → ℝ) (dm g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i ∈ J, ∑ j ∈ J, (dm x j * g x i + m x * dg x j i) * dg x i j

noncomputable def stripBalance (α : ℝ) (J : Finset ι) (m : (ι → ℝ) → ℝ) (dm g : (ι → ℝ) → ι → ℝ)
    (dg : (ι → ℝ) → ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  m x * stripDiv α J g dg x ^ 2 - (∑ i ∈ J, dm x i * g x i) * stripDiv α J g dg x -
    α^2 * (m x * stripNormSq J (g x)) - stripMixed J m dm g dg x

theorem StripDensity.dm_moments (hm : StripDensity α J m dm) (hi : i ∈ J) :
    TestMoments (normalVector ι) (fun x => dm x i) := (hm.2 i hi).2.1.moments _

theorem StripJacobian.g_moments (hg : StripJacobian α J g dg) (hi : i ∈ J) :
    TestMoments (normalVector ι) (fun x => g x i) := (hg.1 i hi i hi).1.moments _

theorem StripJacobian.dg_moments (hg : StripJacobian α J g dg) (hi : i ∈ J) (hj : j ∈ J) :
    TestMoments (normalVector ι) (fun x => dg x i j) := (hg.1 i hi j hj).2.1.moments _

theorem StripJacobian.divTerm_moments (hg : StripJacobian α J g dg) (hi : i ∈ J) :
    TestMoments (normalVector ι) (stripDivTerm α g dg i) :=
  ((observationScore_moments α i).mul (hg.g_moments hi)).sub (hg.dg_moments hi hi)

theorem StripJacobian.div_moments (hg : StripJacobian α J g dg) :
    TestMoments (normalVector ι) (stripDiv α J g dg) :=
  testMoments_sum J fun _ hi => hg.divTerm_moments hi

theorem StripJacobian.sq_moments (hg : StripJacobian α J g dg) :
    TestMoments (normalVector ι) (stripJacobianSq J dg) :=
  testMoments_sum J fun _ hi => testMoments_sum J fun _ hj => (hg.dg_moments hi hj).pow 2

end FPP3
