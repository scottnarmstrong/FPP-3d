module

public import FPP3.Braids.MeshSiteUnion
public import FPP3.Braids.ShellExamples
public import FPP3.Braids.HatTime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regularity at every site and all but a small fraction of scales
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {Q : Bool → ℕ → ℕ → RationalField → ℝ}
variable {κ : ℕ → Kernel RationalField RationalField}


def meshSiteTime (o : MeshSite ν ρ n) : ℚ := hatTime (2^n) o.1.val

noncomputable def meshSitePoint (o : MeshSite ν ρ n) : BraidSpace :=
  labelPosition (motionWidth ν ρ n) o.2.val

def ManyCertified (ν : ProbabilityMeasure RationalField) (ρ C Z δ : ℝ)
    (n : ℕ) (S : Finset ℕ) (L : MeshSite ν ρ n → ℕ → Kernel RationalField RationalField)
    (X : RationalField) : Prop :=
  ∀ o : MeshSite ν ρ n, ((uncertified ν ρ C Z (meshSiteTime o) (meshSitePoint o)
    (L o) S X).card:ℝ) < δ*(S.card:ℝ)

theorem mesh_shell_frequency (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ δ K M : ℝ, 0 < δ → 0 < K → 0 ≤ M →
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ᶠ n : ℕ in atTop, ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
    ∀ L : MeshSite ν ρ n → ℕ → Kernel RationalField RationalField,
      (∀ o k, IsMarkovKernel (L o k)) → (∀ o, ShellLocal ν (meshSiteTime o) (L o)) →
      (ν : Measure RationalField).real {X | ¬ ManyCertified ν ρ C Z δ n S L X}
        ≤ (dyadicSize n)^M := by
  obtain ⟨C,hC,hc⟩ := shell_law hν hρ hr
  refine ⟨C,hC,fun δ K M hδ hK hM => ?_⟩
  have hm := mul_nonneg (add_nonneg hM (by norm_num : (0:ℝ) ≤ 7))
    (log_nonneg (by norm_num : (1:ℝ) ≤ 2))
  obtain ⟨Z,hZ,hh⟩ := hc.frequent hν.1.1.2.2.2.2.2.1 hδ hK hm
  refine ⟨Z,hZ,?_⟩
  filter_upwards [mesh_site_union hν hρ hr M] with n hn
  intro S hs L hl hk
  let A (o : MeshSite ν ρ n) := {X | δ*(S.card:ℝ) ≤ ((uncertified ν ρ C Z
    (meshSiteTime o) (meshSitePoint o) (L o) S X).card:ℝ)}
  have ha := hn A (fun o => hh _ _ _ (hl o) (hk o) S n hs)
  refine (measureReal_mono ?_).trans ha
  intro X hx
  by_contra hb
  exact hx fun o => lt_of_not_ge fun hg => hb (mem_iUnion.mpr ⟨o,hg⟩)

end FPP3
