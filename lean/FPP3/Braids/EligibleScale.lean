module

public import FPP3.Braids.EligibleBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All quantitative choices for the incoming shell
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
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}


def EligibleScale (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (r t : ℚ) (z : BraidSpace) (k N : ℕ) (L σ D₄ M H D δ η ε p₀ : ℝ) : Prop :=
  (∃ hr : 0 < r, X ∉ incomingClash ν hr k t z (visitBound L 1) (visitAction L 1) (2*σ)) ∧
  EligibleShell ν X r t z k N (visitBound L 1) σ D₄ M H D δ η ε p₀

def UniformEligibility (L σ : ℝ) (N : ℕ) (D₄ M H D δ η ε p₀ ξ : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
  ∀ i, NearRecord ν (1/5) i → ∀ r : ℚ, r = i.val.2-i.val.1 →
  ∀ k, (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k) → ∀ t z,
  ∃ A : Set RationalField, MeasurableSet[bandInfo (shellStart t true k) (shellStop t true k)] A ∧
    (ν : Measure RationalField).real A ≤ ξ ∧
    ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
      EligibleScale ν X r t z k N L σ D₄ M H D δ η ε p₀

theorem uniform_eligibility (L : ℝ) (hξ : 0 < ξ) :
    ∃ σ : ℝ, 0 < σ ∧ σ ≤ 1 ∧ ∃ N : ℕ, 0 < N ∧
    visitModulus L 1 * √(1/4/(N:ℝ)) ≤ σ/2 ∧
    ∃ D₄ M : ℝ, 1 ≤ D₄ ∧ 0 ≤ M ∧
    ∀ H D δ η ε : ℝ, 0 ≤ D → 0 < δ → 0 < η → 0 < ε →
      ∃ p₀ > 0, UniformEligibility L σ N D₄ M H D δ η ε p₀ ξ := by
  let R := visitBound L 1
  have hR : 1 ≤ R := visitBound_one L le_rfl
  have he := incomingClash_small (zero_le_one.trans hR) (visitAction L 1)
    (show 0 < ξ/2 by positivity)
  obtain ⟨d,hd,hd',hd''⟩ := (he.and ((show ∀ᶠ d : ℝ in 𝓝[>]0, 0 < d from
    self_mem_nhdsWithin).and (mem_nhdsWithin_of_mem_nhds
      (gt_mem_nhds (show (0:ℝ) < 2 by norm_num))))).exists
  let σ := d/2
  have hσ : 0 < σ := by unfold σ; positivity
  obtain ⟨N,hN,hf⟩ := incomingMesh_fine (visitModulus L 1) hσ
  let α := (1:ℝ)/4/N
  let D₄ := 2*R+σ/4
  have hD₄ : 1 ≤ D₄ := by unfold D₄; linarith
  have hα : 0 < α := by unfold α; positivity
  obtain ⟨M,hM,hu⟩ := uniform_adjustment hα (zero_le_one.trans hD₄)
    (show 0 < σ/4 by positivity) (show 0 ≤ 6*R/α by positivity)
    (show 0 < ξ/2/N by positivity)
  refine ⟨σ,hσ,by unfold σ; linarith only [show d < 2 from hd''],N,hN,hf,D₄,M,hD₄,hM,?_⟩
  intro H D δ η ε hD hδ hη hε
  obtain ⟨p,hp,hh⟩ := hu H D δ (η/2) (ε/2) hD hδ (by positivity) (by positivity)
  refine ⟨p/2,by positivity,?_⟩
  intro ν hν i hi r ht k hk t z
  have hr : 0 < r := ht.symm ▸ sub_pos.mpr i.property
  have hc := hd ν hν i hi r hr ht k t z
  rw [show d = 2*σ by unfold σ;ring] at hc
  obtain ⟨A,hA,hp',ha⟩ := eligible_shell_alarm (ν := ν) (ξ := ξ/2) (t := t) (z := z)
    (η := η) (ε := ε) hN hr hk
    (fun j => hh.connections (zero_le_one.trans hR) hα le_rfl hp hν hi ht
      (incoming_step_duration hr t k hN j.val) z (by linarith) (by linarith))
  refine ⟨_,(incomingClash_observed ν hr hk t z R (visitAction L 1) (2*σ)).union hA,
    (measureReal_union_le _ _).trans ((add_le_add hc hp').trans_eq (by ring)),?_⟩
  filter_upwards [ha] with X hx
  exact fun hX => ⟨⟨hr,fun h => hX (Or.inl h)⟩,hx (fun h => hX (Or.inr h))⟩

end FPP3
