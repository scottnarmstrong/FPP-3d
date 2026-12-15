module

public import FPP3.Braids.RecordBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform conditional adjustment on every near-record scale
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


theorem parent_budget (hJ : 0 < J) (hL : 0 ≤ L₀) (hM : 0 ≤ M) (H : ℝ)
    (hD : 0 ≤ D) (hδ : 0 < δ) (hη : 0 < η) (hε : 0 < ε) :
    ∃ Λ δ', δ' ≤ δ ∧ ParentBudget J L₀ M Λ H D δ' η ε := by
  let Λ := M+|H|+D+1
  have hΛ : 0 < Λ := by unfold Λ; positivity
  let δ' := min δ (min (J^2/(100*Λ)) (min ((J/40)/(L₀+1)) ((η/2)/(L₀+1))))
  have hd : 0 < δ' := by unfold δ'; positivity
  have hi : δ' ≤ δ' := le_rfl
  change δ' ≤ min _ _ at hi
  obtain ⟨hh,hj,hl,he⟩ := (show δ' ≤ δ ∧ δ' ≤ J^2/(100*Λ) ∧
      δ' ≤ (J/40)/(L₀+1) ∧ δ' ≤ (η/2)/(L₀+1) by
    simpa only [le_min_iff] using hi)
  refine ⟨Λ,δ',hh,hL,hΛ,hM,?_,?_,hD,?_,hd,hε,?_,?_,?_⟩
  · unfold Λ
    linarith only [abs_nonneg H,hD]
  · unfold Λ
    linarith only [le_abs_self H,hD,hM]
  · unfold Λ
    linarith only [abs_nonneg H,hM]
  · rw [mul_comm]
    exact (le_div_iff₀ (by positivity)).mp hj
  · linarith only [hd,(le_div_iff₀ (by positivity)).mp hl]
  linarith only [hd,(le_div_iff₀ (by positivity)).mp he]

def UniformAdjustment (α D₄ J L₀ M H D δ η ε p₀ ξ : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
  ∀ i, NearRecord ν (1/5) i → ∀ t₀, t₀ = i.val.2-i.val.1 →
  ∀ a b, BandDuration t₀ a b α → ∀ z, RecordBand ν t₀ a b z D₄ J L₀ M H D δ η ε p₀ ξ

theorem uniform_adjustment (hα : 0 < α) (hD : 0 ≤ D₄) (hJ : 0 < J)
    (hL : 0 ≤ L₀) (hξ : 0 < ξ) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ H D δ η ε : ℝ, 0 ≤ D → 0 < δ → 0 < η → 0 < ε →
      ∃ p₀ > 0, UniformAdjustment α D₄ J L₀ M H D δ η ε p₀ ξ := by
  obtain ⟨M,hm,hf⟩ := fresh_estimate hD hξ
  obtain ⟨f,hf₀,hf₁,hf₂⟩ := ordinary_budget
  refine ⟨M,hm,?_⟩
  intro H D δ η ε hd hδ hη hε
  obtain ⟨Λ,δ',hd',hp⟩ := parent_budget hJ hL hm H hd hδ hη hε
  have hn := nested_programs hf₀ (Eventually.of_forall hf₁) hα hD hJ hη hp
  obtain ⟨T,⟨p,hp',ht⟩,ht'⟩ := (hn.and (hf₂ (ξ/20) (by positivity))).exists
  refine ⟨p,hp',?_⟩
  intro ν hν i hi t₀ ht₀ a b hb z
  subst t₀
  obtain ⟨j,hj,h⟩ := ht ν hν i hi
  have he : NestedProgram ν (i.val.2-i.val.1) (j.val.2-j.val.1)
      (localWidth ν ((i.val.2-i.val.1:ℚ):ℝ)) (localGauge ν ((i.val.2-i.val.1:ℚ):ℝ))
      (√(((j.val.2-j.val.1:ℚ):ℝ)*gaugeEnvelope ν (1/10) ((j.val.2-j.val.1:ℚ):ℝ)))
      (gaugeEnvelope ν (1/10) ((j.val.2-j.val.1:ℚ):ℝ))
      T (f T) α D₄ J L₀ M H D δ' η ε p := by
    rw [stepSize_rat,stepSize_rat]
    exact h
  have hr := sub_pos.mpr i.property
  have hu : ((i.val.2-i.val.1:ℚ):ℝ) ≤ 1 := by rw [stepSize_rat]; exact hi.1
  have hh := he.recordBand hν hr hu hD hm hf ht' hb z
  exact BandControl.relax hh (mul_le_mul_of_nonneg_right hd' (by exact_mod_cast hr.le))

end FPP3
