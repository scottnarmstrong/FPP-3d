module

public import FPP3.Braids.RegionalLibrary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact agreement on the clearance event
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem regionalLibraryPrice_eq (Γ : ℕ × ℕ → RectifiableCurve (Pt 2))
    (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (hΓ : ∀ j, (Γ j).toFun 0 = u₁ ∧ (Γ j).toFun 1 = u₂)
    (hN : ∀ k : ℕ, ∃ l, NearCurve ρ (1 / ((k:ℝ)+1)) (Γ (k,l)))
    (hC : PriceClearance S ρ u₁ u₂) :
    regionalLibraryPrice S Γ ρ = passageTime ρ u₁ u₂ := by
  choose L hL using hN
  have he (k : ℕ) : 0 ≤ 1 / ((k:ℝ)+1) := by positivity
  have hW (k : ℕ) : WithinNoise S (Γ (k,L k)) := by
    intro t ht
    have hh := nearCurve_split hm hb (he k) (hΓ _).1 (hΓ _).2 (hL k) ht
    refine hC _ (hh.trans (add_le_add le_rfl ?_))
    rw [div_le_one (by positivity)]
    exact le_add_of_nonneg_left (Nat.cast_nonneg _)
  let : Nonempty {j // WithinNoise S (Γ j)} := ⟨⟨(0,L 0),hW 0⟩⟩
  apply le_antisymm
  · apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨k,hk⟩ := exists_nat_one_div_lt hε
    exact (regionalLibraryPrice_le Γ (hW k) ρ).trans
      (((pathCost_near_iff hb (he k) _ (hΓ _).1 (hΓ _).2).mp (hL k)).trans
        (add_le_add le_rfl hk.le))
  · exact le_ciInf (fun j => passage_le_pathCost hb (Γ j.val) (hΓ j.val).1 (hΓ j.val).2)

end FPP3
