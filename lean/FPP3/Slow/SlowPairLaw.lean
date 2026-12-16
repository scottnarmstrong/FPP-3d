module

public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowSeparatedHit
public import FPP3.Braids.ContinuumPairs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint occurrence comparison on countable families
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

theorem slow_finite_separated_pair [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hl : ∀ i, l₀ i < l₁ i) (hG : SeparatedPairs l₀ l₁ G) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A := by
  obtain ⟨δ,B,H,hδ,hH,hw⟩ := separated_uniform hG
  exact slow_finite_action_pair hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hH hδ hl hw hcomp (fun i => (hG i).1) hC

theorem slow_countable_action_pair [Countable I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hl : ∀ i, l₀ i < l₁ i) (hG : SeparatedPairs l₀ l₁ G) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A := by
  classical
  let U := pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C
  let E := fun F : Finset I => commonHit
    (pathPairHit (I := F) (G ∘ Subtype.val) (U ∘ (fun x : F × Bool => (x.1.val,x.2))))
  have he : commonHit (pathPairHit G U) = ⋃ F, E F := by
    ext x
    constructor
    · rintro ⟨i,w,hw,hx,hy⟩
      exact mem_iUnion.mpr ⟨{i},⟨i,by simp⟩,w,hw,hx,hy⟩
    · intro hx
      obtain ⟨F,i,w,hw,hx,hy⟩ := mem_iUnion.mp hx
      exact ⟨i.val,w,hw,hx,hy⟩
  have hd : Monotone E := by
    rintro F F' hF x ⟨i,w,hw,hx,hy⟩
    exact ⟨⟨i.val,hF i.property⟩,w,hw,hx,hy⟩
  change (ν : Measure RationalField).real (commonHit (pathPairHit G U)) ≤
    ((ν : Measure RationalField).prod (ν : Measure RationalField)).real (pathPairHit G U)
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _),he,hd.measure_iUnion]
  refine iSup_le fun F => ?_
  let ι := (fun x : F × Bool => (x.1.val,x.2))
  have hi := slow_finite_separated_pair (l₀ := l₀ ∘ ι) (l₁ := l₁ ∘ ι)
    (G := G ∘ (Subtype.val : F → I)) (C := C ∘ ι) hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hcomp (fun i => hl (ι i)) (fun i => hG i.val) (fun i => hC (ι i))
  dsimp only at hi
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _)] at hi
  refine hi.trans (measure_mono ?_)
  rintro z ⟨i,w,hw,hx,hy⟩
  exact ⟨i.val,w,hw,hx,hy⟩

theorem slow_rational_pair_comparison (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    RationalPairComparison ν := by
  intro I _ l₀ l₁ G C hl hG hC
  exact slow_countable_action_pair hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hcomp hl hG hC

end FPP3
