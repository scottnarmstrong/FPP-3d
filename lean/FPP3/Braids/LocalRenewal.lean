module

public import FPP3.Braids.LocalCorrection
public import FPP3.Braids.MeshShellFrequency
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint correction certificates for original and renewed fields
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
variable {κ : ℕ → Kernel RationalField RationalField}


def LocalRegular (ν : ProbabilityMeasure RationalField) (t : ℚ) (z : BraidSpace)
    (X : RationalField) : Prop :=
  ∀ r : ℚ, ∀ hr : 0 < r, (r:ℝ) ≤ 1 → RegularField (localField ν hr t z X)

def LocalControl (ν : ProbabilityMeasure RationalField) (t : ℚ) (z : BraidSpace)
    (L : ℝ) (k : ℕ) (X : RationalField) : Prop :=
  ∀ r : ℚ, ∀ hr : 0 < r, (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k) →
    RegularField (localField ν hr t z X) ∧ LocalCorrection (localField ν hr t z X) r L

theorem localRegular_ae (hν : MomentLimit ν) (t : ℚ) (z : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), LocalRegular ν t z X :=
  ae_all_iff.mpr fun _ => ae_all_iff.mpr fun hr => ae_all_iff.mpr fun hr' =>
    localField_regular hν hr hr' t z

theorem ShellRegular.control (h : ShellRegular ν (1/5) C Z t z k X) (hν : MomentLimit ν)
    (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hC : 0 ≤ C) (hZ : 1 ≤ Z) (hK : 1 ≤ K) (hX : LocalRegular ν t z X) :
    LocalControl ν t z (localFactor (shellFactor C Z K)) k X := by
  intro r hr hu
  have hh := hX r hr (hu.2.trans (dyadicSize_le k))
  exact ⟨hh,h.correction hν hg hC hZ hK hr hu hh⟩

def LocalCertified (ν : ProbabilityMeasure RationalField) (t : ℚ) (z : BraidSpace)
    (κ : ℕ → Kernel RationalField RationalField) (L : ℝ) (k : ℕ) (X : RationalField) :=
  LocalControl ν t z L k X ∧ (κ k X).real {Y | ¬ LocalControl ν t z L k Y} ≤ 1/10

theorem ShellLocal.control [∀ k, IsMarkovKernel (κ k)] (h : ShellLocal ν t κ)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hC : 0 ≤ C) (hZ : 1 ≤ Z) (hK : 1 ≤ K) (z : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ k : ℕ, ShellCertified ν (1/5) C Z t z κ k X →
      LocalCertified ν t z κ (localFactor (shellFactor C Z K)) k X := by
  have he := localRegular_ae hν t z
  refine ae_all_iff.mpr fun k => ?_
  have hu : ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(κ k X), LocalRegular ν t z Y := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [(h k).1]
    exact he
  filter_upwards [he,hu] with X hx hy
  intro hs
  refine ⟨hs.1.control hν hg hC hZ hK hx,
    (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans hs.2⟩
  filter_upwards [hy] with Y hY
  exact fun hf hh => hf (ShellRegular.control hh hν hg hC hZ hK hY)

end FPP3
