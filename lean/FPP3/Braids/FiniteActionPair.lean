module

public import FPP3.Braids.ActionMeshPair
public import FPP3.Braids.LimitPairHit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint occurrence for finitely many compact relations between paths
-/

public section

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
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I × Bool → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {U : I × Bool → RationalField → RationalTrajectory → Prop}
variable {C : I × Bool → RationalTrajectory → ℝ}

theorem event_agreement_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {S : ℕ → Set Ω} {A : Set Ω}
    (hS : ∀ n, MeasurableSet (S n)) (hA : MeasurableSet A)
    (h : ∀ᵐ ω ∂P, ∀ᶠ n in atTop, ω ∈ S n ↔ ω ∈ A) :
    Tendsto (fun n => P.real (S n)) atTop (𝓝 (P.real A)) := by
  have hh : ∀ᵐ ω ∂P, Tendsto (fun n => eventTest (S n) ω) atTop (𝓝 (eventTest A ω)) := by
    filter_upwards [h] with ω hω
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hω] with n hn
    exact eventTest_agree.mpr hn.symm
  have ht := tendsto_integral_of_dominated_convergence (μ := P) (F := fun n => eventTest (S n))
    (f := eventTest A) (fun _ => (1:ℝ))
    (fun n => (eventTest_measurable (hS n)).aestronglyMeasurable) (integrable_const _)
    (fun n => Eventually.of_forall (eventTest_unit (S n)).norm) hh
  simp only [eventTest_integral P (hS _),eventTest_integral P hA] at ht
  exact ht

theorem action_mesh_limit [Finite I] (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hG : ∀ i, IsCompact (G i)) (hl : ∀ i, l₀ i < l₁ i) (hC : ∀ i, Continuous (C i)) :
    Tendsto (fun n : ℕ => ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
      (pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁
      (fun i w => C i w + 1 / ((n:ℝ) + 1)) (Nat.factorial n)))) atTop
      (𝓝 (((ν : Measure RationalField).prod (ν : Measure RationalField)).real (pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)))) := by
  refine event_agreement_limit (fun n => (pairMesh_closed hG l₀ l₁
    (fun i => (hC i).add continuous_const) _).measurableSet)
    (pairBudget_hit_closed hG l₀ l₁ hC).measurableSet ?_
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae hcomp,
    Measure.quasiMeasurePreserving_snd.ae hcomp] with z hx hy
  exact action_mesh_pair hG hl hC hx hy

theorem finite_action_pair [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : PairWindow l₀ l₁ G δ B H) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hK : ∀ i, IsCompact (G i)) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A := by
  dsimp only
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have ht := (action_mesh_limit hcomp hK hl hC).add_const ε
  refine ge_of_tendsto ht ?_
  have hh := limit_pair_hit hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hH hδ hl hG hK hε
  filter_upwards [factorial_tendsto_atTop.eventually hh] with n hn
  exact (measureReal_mono (preimage_mono (action_strict_pair hl G C n))).trans
    (hn (fun i w => C i w + 1 / ((n:ℝ) + 1)) (fun i => (hC i).add continuous_const))

end FPP3
