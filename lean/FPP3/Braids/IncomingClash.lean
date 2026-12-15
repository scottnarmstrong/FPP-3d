module

public import FPP3.Braids.ClashTest
public import FPP3.Braids.IncomingBand
public import FPP3.Braids.WorldInterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint close paths in the incoming shell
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


def incomingClash (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (k : ℕ) (t : ℚ) (z : BraidSpace) (B D δ : ℝ) : Set RationalField :=
  localField ν hr t z ⁻¹' clashTest (incomingStart r k) (incomingEnd r k) B D δ

theorem incomingClash_observed (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (t : ℚ) (z : BraidSpace) (B D δ : ℝ) :
    MeasurableSet[bandInfo (shellStart t true k) (shellStop t true k)]
      (incomingClash ν hr k t z B D δ) := by
  let a := incomingStart r k
  let b := incomingEnd r k
  obtain ⟨hl,hu⟩ := incoming_shell hk t
  have ha : (shellStart t true k:ℝ) ≤ (r:ℝ)*a+(t:ℝ) := by
    exact_mod_cast (show shellStart t true k ≤ r*a+t from hl)
  have hb : (r:ℝ)*b+(t:ℝ) ≤ (shellStop t true k:ℝ) := by
    exact_mod_cast (show r*b+t ≤ shellStop t true k from hu)
  obtain ⟨A,hA,hv⟩ := clashTest_observed a b B D δ
  refine ⟨incomingClash ν hr k t z B D δ,
    (clashTest_measurable _ _ _ _ _).preimage (localField_continuous ν hr t z).measurable,?_⟩
  ext X
  change localField ν hr t z (restrictRational _ _ X) ∈ clashTest a b B D δ ↔
    localField ν hr t z X ∈ clashTest a b B D δ
  rw [← hv,mem_preimage,mem_preimage,localField_restricted _ _ _ _ _ ha hb]

theorem incomingClash_small (hB : 0 ≤ B) (D : ℝ) (hξ : 0 < ξ) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν (1/5) i → ∀ (r : ℚ) (hr : 0 < r), r = i.val.2-i.val.1 →
      ∀ k t z, (ν : Measure RationalField).real (incomingClash ν hr k t z B D δ) ≤ ξ := by
  have ht (a : ℚ) := affine_clash_small (by norm_num : (0:ℝ) < 1/5) (by norm_num)
    (show a < a+1/4 by linarith) hB D hξ
  filter_upwards [ht (-3/2),ht (-1)] with δ h₁ h₂
  intro ν hν i hi r hr he k t z
  subst r
  have hh : RecordLaw (scaleLaw ν (1/5) i) (1/5) := ⟨ν,i,hν,hi,rfl⟩
  have hf := (localField_preserving hν t z i).measure_preimage_le
    (clashTest (incomingStart (i.val.2-i.val.1) k) (incomingEnd (i.val.2-i.val.1) k) B D δ)
  refine (ENNReal.toReal_mono (measure_ne_top _ _) hf).trans
    ((measureReal_mono (clashTest_subset _ _ _ _ _)).trans ?_)
  unfold incomingEnd incomingStart
  split
  · exact h₁ _ hh
  exact h₂ _ hh

end FPP3
