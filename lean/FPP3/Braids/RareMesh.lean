module

public import FPP3.Braids.RareShell
public import FPP3.Braids.SiteInput
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous rarity across the mesh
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
variable {G : ℕ → RationalField → Prop} {U' : ℕ → Set RationalField} {F' : ℕ → RationalField → Prop}


def RareMesh (ν : ProbabilityMeasure RationalField) (n : ℕ) (K M δ ξ : ℝ) : Prop :=
  ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
  ∀ G : MeshSite ν (1/5) n → ℕ → RationalField → Prop,
    (∀ o, RareShell ν (meshSiteTime o) ξ S (G o)) →
    (ν : Measure RationalField).real {X | ¬ ∀ o, ManyTests S δ (G o) X} ≤ (dyadicSize n)^M

theorem rare_mesh (hν : MomentLimit ν) (hK : 0 < K) (hM : 0 ≤ M) (hδ : 0 < δ) :
    ∃ ξ > 0, ∀ᶠ n : ℕ in atTop, RareMesh ν n K M δ ξ := by
  have hm := mul_nonneg (add_nonneg hM (by norm_num : (0:ℝ) ≤ 7))
    (log_nonneg (by norm_num : (1:ℝ) ≤ 2))
  obtain ⟨α,hα,h⟩ := shell_rate_choice hδ hK hm
  refine ⟨exp (-α),exp_pos _,?_⟩
  filter_upwards [mesh_site_union hν (by norm_num : (0:ℝ)<1/5) (by norm_num) M] with n hn
  intro S hs G hg
  let A (o : MeshSite ν (1/5) n) := {X | ¬ ManyTests S δ (G o) X}
  have hh (o) := (hg o).frequency hν.1.1.2.2.2.2.2.1 hα h hK hm hs
  refine (measureReal_mono ?_).trans (hn A fun o =>
    (hh o).trans (le_mul_of_one_le_left (exp_pos _).le (by norm_num)))
  intro X hx
  obtain ⟨o,ho⟩ := not_forall.mp hx
  exact mem_iUnion.mpr ⟨o,ho⟩

theorem ManyTests.inter (h : ManyTests S δ G X) (h' : ManyTests S ε F' X) :
    ManyTests S (δ+ε) (fun k Y => G k Y ∧ F' k Y) X := by
  obtain ⟨J,hJ,hj,hg⟩ := h
  obtain ⟨T,hT,ht,hf⟩ := h'
  have hu : ((J ∪ T).card : ℝ) ≤ S.card := by
    exact_mod_cast Finset.card_le_card (Finset.union_subset hJ hT)
  have he : ((J ∪ T).card : ℝ) + (J ∩ T).card = J.card + (T.card:ℝ) := by
    exact_mod_cast Finset.card_union_add_card_inter J T
  refine ⟨J ∩ T,Finset.inter_subset_left.trans hJ,by linarith only [hj,ht,hu,he],?_⟩
  intro k hk
  obtain ⟨hl,hr⟩ := Finset.mem_inter.mp hk
  exact ⟨hg k hl,hf k hr⟩

end FPP3
