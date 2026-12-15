module

public import FPP3.Braids.DecisionCut
public import FPP3.Braids.DecisionPersistence
public import FPP3.Braids.SeparatedCylinders
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fixed spacing nests every later band in each earlier inner cylinder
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}
variable {Rel : RationalField → RationalField → Prop} {U' V' : Set RationalField}
variable {Pₐ : ℕ} {S₀' : Finset ℕ}


def DecisionSpacing (ν : ProbabilityMeasure RationalField) (D₄ : ℝ) (m Pₐ : ℕ) :=
  ∀ {k k' : ℕ}, k + Pₐ ≤ k' → ∀ {r r' : ℚ},
    (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k) →
    (r':ℝ) ∈ Ioc (dyadicSize (k'+1)) (dyadicSize k') →
    ∀ {t a b : ℚ}, InShell t k' a b → ∀ z,
    exteriorInfo (decisionCut t k m) t (ball z (localWidth ν r/2))ᶜ ≤
      exteriorInfo a b (ball z (D₄*localWidth ν r'))ᶜ

theorem decision_spacing (hν : MomentLimit ν) (hD : 1 ≤ D₄) (m : ℕ) :
    ∃ Pₐ, 0 < Pₐ ∧ DecisionSpacing ν D₄ m Pₐ := by
  have hp := zero_lt_one.trans_le hD
  have he : 0 < 1/(2*D₄) := by positivity
  obtain ⟨δ,hδ,_,hd⟩ := separated_cylinders hν (M:=1) le_rfl he
  obtain ⟨P,hP,hp'⟩ := index_distance hδ
  refine ⟨P+m+1,by omega,?_⟩
  intro k k' hk r r' hr hr' t a b ha z
  have h₁ := (dyadicSize_pos _).trans hr.1
  have h₂ := (dyadicSize_pos _).trans hr'.1
  have h₃ := hp' (show k+P ≤ k' by omega) hr.1 hr'.2
  have hh := (hd (r:=r') (r':=r) (by exact_mod_cast h₂) (by exact_mod_cast h₁)
    (hr.2.trans (dyadicSize_le _)) h₃ (H:=0) le_rfl zero_le_one (H':=2) le_rfl).1
  have hw : D₄*localWidth ν r' ≤ localWidth ν r/2 := by
    rw [one_div,le_inv_mul_iff₀ (by positivity)] at hh
    linarith only [hh]
  have hc := (decisionCut_shellStart t (show k+(m+1) ≤ k' by omega)).trans ha.1
  have hu : b ≤ t := ha.2.trans ((shellInterval_bounds t k').2.1.trans_le
    (sub_le_self _ (dyadicRat_pos _).le))
  exact exteriorInfo_mono (by exact_mod_cast hc) (by exact_mod_cast hu)
    (compl_subset_compl.mpr (ball_subset_ball hw))

theorem incoming_in_shell (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ) (i : Fin N) :
    InShell t k (incomingFace r t k N i.val) (incomingFace r t k N (i.val+1)) :=
  ⟨(incomingFace_shell hr hk t (Fin.pos i) i.isLt.le).1,
    (incomingFace_shell hr hk t (Fin.pos i) i.isLt).2⟩

end FPP3
