module

public import FPP3.Braids.RenewalBand
public import FPP3.Braids.MeshLocalFrequency
public import FPP3.Braids.ProbableMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regularity at most selected scales under actual cylinder resampling
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


noncomputable def meshRenewal (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (o : MeshSite ν (1/5) n) (k : ℕ) :=
  markRenewal ν (r₀ k) (localWidth ν (r₀ k)) (H₀ k) (meshCenter ν (r₀ k) o)

instance meshRenewal_markov (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (o : MeshSite ν (1/5) n) (k : ℕ) :
    IsMarkovKernel (meshRenewal ν n r₀ H₀ o k) := by
  unfold meshRenewal
  infer_instance

theorem meshRenewal_local (hν : MomentLimit ν) (n : ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (o : MeshSite ν (1/5) n) :
    ShellLocal ν (meshSiteTime o) (meshRenewal ν n r₀ H₀ o) :=
  shellLocal_renewal hν (meshSiteTime o)
    (fun k => markStart (r₀ k) (meshCenter ν (r₀ k) o))
    (fun k => markStop (r₀ k) (meshCenter ν (r₀ k) o))
    (fun k => markOutside (localWidth ν (r₀ k)) (H₀ k) (meshCenter ν (r₀ k) o))

theorem mesh_mark_frequency (hν : MomentLimit ν) (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ L : ℝ, 0 ≤ L ∧ ∀ᶠ n : ℕ in atTop, ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
    ∀ (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ),
      (ν : Measure RationalField).real
        {X | ¬ ManyLocal ν L δ n S (meshRenewal ν n r₀ H₀) X} ≤ (dyadicSize n)^M := by
  obtain ⟨L,hL,hh⟩ := mesh_local_frequency hν hδ hK hM
  refine ⟨L,hL,?_⟩
  filter_upwards [hh] with n hn
  exact fun S hs r₀ H₀ => hn S hs _ (fun _ _ => inferInstance) (meshRenewal_local hν n r₀ H₀)

end FPP3
