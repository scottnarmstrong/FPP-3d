module

public import FPP3.Braids.MeshCount
public import FPP3.Braids.PathWindow
public import FPP3.Braids.RegionalProxy
public import FPP3.Braids.RegionalStepBound
public import FPP3.Braids.SpatialRegion
public import FPP3.Braids.UniformNodes
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Localizing mesh costs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

def GridClearance (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (S : Set (Pt 2)) (E : Set BraidSpace)
    (B H : ℝ) (s t : ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ k < N, StepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) ρ

theorem uniformTimes_real_step (s t : ℚ) (N k : ℕ) :
    (uniformTimes s t N (k+1) : ℝ) - (uniformTimes s t N k : ℝ) = ((t:ℝ)-(s:ℝ))/N := by
  exact_mod_cast uniformTimes_step s t N k

theorem GridClearance.link (h : GridClearance L M j S E B H s t N ρ)
    (hw : w ∈ pathWindow (Icc s t) E B H) (hst : s < t) (hk : k < N) :
    PriceClearance S ρ (recordPoint L M j (uniformTimes s t N k) (w (uniformTimes s t N k)))
      (recordPoint L M j (uniformTimes s t N (k+1)) (w (uniformTimes s t N (k+1)))) := by
  have hN := Nat.zero_lt_of_lt hk
  have hl := uniformTimes_mem hst hN hk.le
  have hr := uniformTimes_mem hst hN hk
  refine h k hk _ (hw.2.1 _ hl) (pathWindow_norm hw _) _ ?_
  rw [← uniformTimes_real_step s t N k]
  exact pathWindow_modulus hw hl hr (uniformTimes_strict hst hN (Nat.lt_succ_self _))

theorem grid_failure_bound [IsFiniteMeasure μ] (hN : 0 < N)
    (h : ∀ k : ℕ, μ.real {ω | ¬ StepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2) :
    μ.real {ω | ¬ GridClearance L M j S E B H s t N (convolutionDensity f σ ω)} ≤ D/N := by
  let A (k : ℕ) := {ω | ¬ StepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)}
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  refine (finite_failure_union (P := μ) (A := fun k : Fin N => A k) ?_ (fun k => h k)).trans_eq ?_
  · intro ω hω
    by_contra he
    apply hω
    intro k hk
    by_contra hh
    exact he (mem_iUnion.mpr ⟨⟨k,hk⟩,hh⟩)
  · rw [Fintype.card_fin]
    field_simp

theorem regional_grid_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hst : s < t) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ E : Set BraidSpace, μ.real {ω | ¬ GridClearance L M j (spatialRegion (recordWidth M j (L j)) δ E) E B H s t N
        (convolutionDensity f σ ω)} ≤ D/N := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have ht : 0 < (t:ℝ)-(s:ℝ) := sub_pos.mpr (by exact_mod_cast hst)
  obtain ⟨D,hD,hh⟩ := regional_step_bound hμ hrad hf hσ ha hb hX h hH hδ B ht
  refine ⟨D,hD,?_⟩
  filter_upwards [hh,eventually_gt_atTop 0] with N hN hN'
  filter_upwards [hN] with j hj
  exact fun E => grid_failure_bound hN' fun k => hj _ _ (uniformTimes_real_step s t N k) E

theorem regional_link (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (S : Set (Pt 2)) (w : RationalTrajectory) (hst : s < t) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω)
        (recordPoint L M j s (w s)) (recordPoint L M j t (w t)) →
        g ω = linkCost (recordRational hf hσ hb L M j ω) w s t := by
  obtain ⟨T,hT,he⟩ := regional_passage_proxy hf hσ ha hb S
    (recordPoint L M j s (w s)) (recordPoint L M j t (w t))
  refine ⟨fun ω => (T ω - ((t:ℝ)-(s:ℝ))*L j)/recordScale M j (L j),?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact (hT.sub measurable_const).div_const _
  · intro ω hω
    dsimp only
    rw [he ω hω,linkCost_strict _ _ hst]
    rfl

theorem regional_mesh (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (S : Set (Pt 2)) (hst : s < t) (hN : 0 < N)
    (hw : w ∈ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, GridClearance L M j S E B H s t N (convolutionDensity f σ ω) →
        g ω = meshCost (recordRational hf hσ hb L M j ω) w (uniformTimes s t N) N := by
  choose g hg he using fun k => regional_link hf hσ ha hb L M j S w
    (uniformTimes_strict hst hN (Nat.lt_succ_self k))
  refine ⟨fun ω => ∑ k ∈ Finset.range N, g k ω,?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact Finset.measurable_fun_sum _ (fun k _ => hg k)
  · intro ω hω
    exact Finset.sum_congr rfl fun k hk =>
      he k ω (hω.link hw hst (Finset.mem_range.mp hk))

end FPP3
