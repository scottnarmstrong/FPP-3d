module

public import FPP3.Braids.LocalRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Correction estimates at almost all selected scales around every site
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
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


open scoped Classical

def ManyLocal (ν : ProbabilityMeasure RationalField) (L δ : ℝ)
    (n : ℕ) (S : Finset ℕ) (J : MeshSite ν (1/5) n → ℕ → Kernel RationalField RationalField)
    (X : RationalField) : Prop :=
  ∀ o : MeshSite ν (1/5) n, ((S.filter (fun k => ¬LocalCertified ν
    (meshSiteTime o) (meshSitePoint o) (J o) L k X)).card:ℝ) < δ*(S.card:ℝ)

theorem mesh_local_frequency (hν : MomentLimit ν) (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ L : ℝ, 0 ≤ L ∧ ∀ᶠ n : ℕ in atTop, ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
    ∀ J : MeshSite ν (1/5) n → ℕ → Kernel RationalField RationalField,
      (∀ o k, IsMarkovKernel (J o k)) → (∀ o, ShellLocal ν (meshSiteTime o) (J o)) →
      (ν : Measure RationalField).real {X | ¬ ManyLocal ν L δ n S J X}
        ≤ (dyadicSize n)^M := by
  obtain ⟨B,hB,hg⟩ := gauge_ratio (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  obtain ⟨C,hC,hc⟩ := mesh_shell_frequency hν (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  obtain ⟨Z,hZ,hh⟩ := hc δ K M hδ hK hM
  let L := localFactor (shellFactor C Z B)
  refine ⟨L,localFactor_nonneg (shellFactor_nonneg hC.le (zero_le_one.trans hZ)
    (zero_le_one.trans hB)),?_⟩
  filter_upwards [hh] with n hn
  intro S hs J hJ hk
  have he (o : MeshSite ν (1/5) n) :=
    (hk o).control hν (hg ν hν) hC.le hZ hB (meshSitePoint o)
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    (hn S hs J hJ hk)
  filter_upwards [ae_all_iff.mpr he] with X hx
  intro hv hu
  refine hv fun o => lt_of_le_of_lt ?_ (hu o)
  have hi : S.filter (fun k => ¬LocalCertified ν (meshSiteTime o) (meshSitePoint o) (J o) L k X)
      ⊆ uncertified ν (1/5) C Z (meshSiteTime o) (meshSitePoint o) (J o) S X := by
    intro k hks
    obtain ⟨hs',hl⟩ := Finset.mem_filter.mp hks
    exact Finset.mem_filter.mpr ⟨hs',fun ht => hl (hx o k ht)⟩
  exact_mod_cast Finset.card_le_card hi

end FPP3
