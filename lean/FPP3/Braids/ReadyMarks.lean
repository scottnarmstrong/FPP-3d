module

public import FPP3.Braids.MarkRoom
public import FPP3.Braids.MeshMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deterministic rows at every active site supply marks of positive density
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}


theorem ready_radius (hl : MarkLaw L₀ ε ζ θ K M c)
    (hs : LoweringRows ν S r₀ H₀ ε ζ c K M) (hr : MarkRoom ν ℓ d B D S r₀)
    (ht : LocalizedSites X n ℓ p₀ e₀ (motionWidth ν (1/5) n) d B D (P₁ X) (P₂ X))
    (hw : 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o₀ X)
    (hk : k ∈ S)
    (hc : LocalCertified ν (meshSiteTime o₀) (meshSitePoint o₀)
      (meshRenewal ν n r₀ H₀ o₀) L₀ k X) :
    ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o₀ X := by
  obtain ⟨hp,_,hh,hk'⟩ := hs k hk
  obtain ⟨ha,hb⟩ := meshMass_active ht hw
  obtain ⟨_,hW,hQ,hv⟩ := hr k hk
  exact ⟨hp,hk'.1,hh.2,hl.2.2.2.1 _ hh.1,hr.valid hk hp ha,hc,hv,_,_,hW,hQ,hb⟩

def ActiveMarks (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ θ c L M ℓ δ : ℝ) (p : BraidSpace)
    (o : MeshSite ν (1/5) n) (X : RationalField) :=
  ∃ J : Finset ℕ, J ⊆ S ∧ (1-δ)*S.card < (J.card:ℝ) ∧
  ∀ j ∈ J, ReadyRadius ν n r₀ H₀ ε ζ θ L M ℓ p j o X ∧
    X ∈ rowMarks ν ℓ p (markingRadius L M) c r₀ H₀ (closeSlack ν θ r₀ H₀) j
      (meshCenter ν (r₀ j) o)

theorem active_marks (hν : MomentLimit ν) (hx : TypicalField X) (hL : 0 ≤ L₀)
    (hℓ : 1 ≤ ℓ) (hl : MarkLaw L₀ ε ζ θ K M c)
    (hs : LoweringRows ν S r₀ H₀ ε ζ c K M) (hr : MarkRoom ν ℓ d B D S r₀)
    (ht : LocalizedSites X n ℓ p₀ e₀ (motionWidth ν (1/5) n) d B D (P₁ X) (P₂ X))
    (hw : 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o₀ X)
    (hm : ManyLocal ν L₀ δ n S (meshRenewal ν n r₀ H₀) X)
    (hf : RowLowering ν n S r₀ H₀ ε ζ c L₀ X) :
    ActiveMarks ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ o₀ X := by
  classical
  let Good := fun j => LocalCertified ν (meshSiteTime o₀) (meshSitePoint o₀)
    (meshRenewal ν n r₀ H₀ o₀) L₀ j X
  refine ⟨S.filter Good,Finset.filter_subset _ _,?_,?_⟩
  · have hh : ((S.filter Good).card:ℝ) + ((S.filter fun i => ¬Good i).card:ℝ) = S.card :=
      by exact_mod_cast Finset.card_filter_add_card_filter_not Good
    have hu : ((S.filter fun i => ¬Good i).card:ℝ) < δ*S.card := hm o₀
    linarith only [hh,hu]
  intro j hj
  obtain ⟨hi,hj'⟩ := Finset.mem_filter.mp hj
  have hh := ready_radius hl hs hr ht hw hi hj'
  exact ⟨hh,hf.mark hν hx hL hℓ hi hh⟩

end FPP3
