module

public import FPP3.Slow.SlowCatalogue
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.FiniteActionPair
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passage to the limit for finite path families
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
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

theorem slowRecord_pair_hit [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : PairWindow l₀ l₁ G δ B H) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ C : I × Bool → RationalTrajectory → ℝ,
      (∀ i, Continuous (C i)) →
      let Q := (slowLawAt hμ hf hσ ha hb L M j : Measure RationalField)
      let A := pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N)
      Q.real (commonHit A) ≤ (Q.prod Q).real A + ε := by
  choose D hDc hD using fun i => TopologicalSpace.exists_countable_dense (G i)
  let : ∀ i, Countable (D i) := fun i => (hDc i).to_subtype
  let J := Σ i, D i
  let α : J → I × Bool := fun r => (r.1,false)
  let β : J → I × Bool := fun r => (r.1,true)
  let X₀ : J → RationalTrajectory := fun r => r.2.val.val.1
  let X₁ : J → RationalTrajectory := fun r => r.2.val.val.2
  have hw (r : J) := hG r.1 r.2.val.val r.2.val.property
  have hr := slowRecord_mesh_pair (α := α) (β := β) (X₀ := X₀) (X₁ := X₁)
    hμ hrad hf hσ ha hb hX h hf₀ hm hH hδ hl (fun r => (hw r).1)
    (fun r => (hw r).2.1) (fun r => (hw r).2.2) hε
  filter_upwards [hr] with N hN
  filter_upwards [hN] with j hj
  intro C hC
  dsimp only
  rw [pairMesh_dense hD l₀ l₁ hC]
  exact hj (fun r => C (α r) (X₀ r)) (fun r => C (β r) (X₁ r))

theorem slow_limit_pair_hit [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : PairWindow l₀ l₁ G δ B H) (hK : ∀ i, IsCompact (G i)) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ C : I × Bool → RationalTrajectory → ℝ, (∀ i, Continuous (C i)) →
      (ν : Measure RationalField).real
        (commonHit (pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N))) ≤
        ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
          (pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N)) + ε := by
  filter_upwards [slowRecord_pair_hit hμ hrad hf hσ ha hb hX h hf₀ hm hH hδ hl hG hε] with N hN
  intro C hC
  refine open_closed_prod_bound hν (commonHit_open (pairMesh_open G l₀ l₁ C N))
    (pairMesh_closed hK l₀ l₁ hC N) hε.le ?_
  filter_upwards [hφ.tendsto_atTop.eventually hN] with j hj
  exact (hj C hC).trans (add_le_add (measureReal_mono (pairMesh_subset G l₀ l₁ C N)) le_rfl)

theorem slow_finite_action_pair [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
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
  have hh := slow_limit_pair_hit hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hH hδ hl hG hK hε
  filter_upwards [factorial_tendsto_atTop.eventually hh] with n hn
  exact (measureReal_mono (preimage_mono (action_strict_pair hl G C n))).trans
    (hn (fun i w => C i w + 1 / ((n:ℝ) + 1)) (fun i => (hC i).add continuous_const))

end FPP3
