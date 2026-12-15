module

public import FPP3.Braids.EndpointApproximation
public import FPP3.Braids.UniformAdjustment
public import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One conditional test for all admissible guides and offsets
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}


def SimultaneousGuides (ν : ProbabilityMeasure RationalField) (a b : ℚ) (z : BraidSpace)
    (R J L₀ : ℝ) (t₀ : ℚ) (M Q₀ H D δ η ε p₀ ξ : ℝ) : Prop :=
  ∃ A : Set RationalField, MeasurableSet[bandInfo a b] A ∧
    (ν : Measure RationalField).real A ≤ ξ ∧
    ∃ S₀, D ≤ S₀ ∧ ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
    ∀ Φ, TubeGuides Φ a b z R J L₀ → ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D) →
      let μ := renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ) X
      BandSuccess μ p₀ X a b z R t₀ M Q₀ (fun p => Φ p a) (fun p => Φ p b) S₀ H δ η ε ω

theorem BandControl.simultaneous
    (h : BandControl ν a b z R J L₀ t₀ M Q₀ H D δ η ε p₀ ξ)
    (hab : a < b) (hη : η < η') (hε : ε < ε') (hp : 0 < p₀) :
    SimultaneousGuides ν a b z R J L₀ t₀ M Q₀ H D δ η' ε' (p₀/2) ξ := by
  obtain ⟨A,hA,hp',S,hS,hh⟩ := h
  refine ⟨A,hA,hp',S,hS,?_⟩
  let G := {Φ | TubeGuides Φ a b z R J L₀}
  by_cases hg : G.Nonempty
  · let : Nonempty G := hg.to_subtype
    have hu := ae_all_iff.mpr (fun n : ℕ => hh _ (denseSeq G n).property)
    filter_upwards [hu] with X hx
    intro hX Φ hΦ ω hω
    let V : G := ⟨Φ,hΦ⟩
    obtain ⟨f,hf,ht⟩ := mem_closure_iff_seq_limit.mp (denseRange_denseSeq G V)
    have he (p : Bool) (t : ℚ) :
        Tendsto (fun n => (f n).val p t) atTop (𝓝 (Φ p t)) := by
      have hv : Tendsto (fun n => (f n).val) atTop (𝓝 V.val) :=
        (continuous_subtype_val.tendsto V).comp ht
      exact tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hv p) t
    refine bandSuccess_limit hab (fun p => he p a) (fun p => he p b) hη hε hp ?_
    intro n
    obtain ⟨m,hm⟩ := hf n
    rw [← hm]
    exact hx m hX ω hω
  exact ae_of_all _ fun _ _ Φ hΦ => False.elim (hg ⟨Φ,hΦ⟩)

theorem UniformAdjustment.simultaneous
    (h : UniformAdjustment α D₄ J L₀ M H D δ η ε p₀ ξ)
    (hp : 0 < p₀) (hν : MomentLimit ν) (hi : NearRecord ν (1/5) i)
    (ht : t₀ = i.val.2-i.val.1) (hab : a < b) (hb : BandDuration t₀ a b α)
    (z : BraidSpace) (hη : η < η') (hε : ε < ε') :
    let W₀ := localWidth ν t₀
    let Q₀ := localGauge ν t₀
    SimultaneousGuides ν a b z (D₄*W₀) (J*W₀) (L₀*W₀/(t₀:ℝ))
      t₀ M Q₀ (H*Q₀) (D*Q₀) (δ*(t₀:ℝ)) (η'*W₀) (ε'*Q₀) (p₀/2) ξ := by
  have he : (t₀:ℝ) = stepSize i := by rw [ht,stepSize_rat]
  have hu : 0 < (t₀:ℝ) := he.symm ▸ stepSize_pos i
  have hv : (t₀:ℝ) ≤ 1 := he.trans_le hi.1
  exact BandControl.simultaneous (h ν hν i hi t₀ ht a b hb z) hab
    (mul_lt_mul_of_pos_right hη (localWidth_pos hν hu hv))
    (mul_lt_mul_of_pos_right hε (localGauge_pos hν hu hv)) hp

end FPP3
