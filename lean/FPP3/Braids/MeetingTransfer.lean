module

public import FPP3.Braids.StrictPrefixes
public import FPP3.Braids.UnchangedBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring arrival comparisons through an unchanged suffix
-/

public section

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


theorem trackGraph_near (h : (u,x) ∈ trackGraph l m' w) (hη : 0 < η) :
    ∃ a ∈ Icc l m', |u-a| ≤ η/2 ∧ dist x (w a) ≤ η/2 ∧ ‖w a‖ ≤ ‖x‖+1 := by
  obtain ⟨_,⟨a,ha,rfl⟩,hd⟩ := Metric.mem_closure_iff.mp h _ (show 0 < min (η/2) 1 by positivity)
  rw [Prod.dist_eq,Real.dist_eq] at hd
  obtain ⟨hh,hx⟩ := max_lt_iff.mp hd
  obtain ⟨hl,hl'⟩ := lt_min_iff.mp hx
  refine ⟨a,ha,(lt_min_iff.mp hh).1.le,hl.le,?_⟩
  have hh' := norm_sub_norm_le (w a) x
  rw [← dist_eq_norm,dist_comm] at hh'
  linarith only [hh',hl']

theorem Arrives.cross_transfer (hw : Arrives X ℓ p₁ t x w) (hX : RegularField X)
    (hY : RegularField Y) (hℓ : 0 ≤ ℓ) (he : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (q : BraidSpace) (hs : 0 ≤ s) (hb : b ≤ s) (ht : s ≤ t) :
    arrivalPrice Y ℓ q t x ≤ arrivalPrice Y ℓ q s (w s) +
      (arrivalPrice X ℓ p₁ t x - arrivalPrice X ℓ p₁ s (w s)) := by
  have hh := he.action ht (Or.inr hb) (hw.split hX.1 hX.2.1 hℓ hs ht).2
  have hl := arrivalPrice_extend hY.1 hY.2.1 hℓ q hs ht hh
  rwa [hw.1] at hl

theorem crossing_transfer (hw : Arrives X ℓ p₁ t y w) (hz : Arrives Y ℓ q₁ t z w')
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (he : SameTimeExterior (a:ℝ) (b:ℝ) X Y) (hl : 0 < l) (hb : b ≤ l) (ht : m' ≤ t)
    (hd : ¬Disjoint (trackGraph l m' w) (trackGraph l m' w')) :
    arrivalPrice X ℓ p₁ t z + arrivalPrice Y ℓ q₁ t y ≤
      arrivalPrice X ℓ p₁ t y + arrivalPrice Y ℓ q₁ t z := by
  obtain ⟨⟨u,x⟩,hu,hu'⟩ := Set.not_disjoint_iff.mp hd
  by_contra! h
  let ε := (arrivalPrice X ℓ p₁ t z + arrivalPrice Y ℓ q₁ t y -
    (arrivalPrice X ℓ p₁ t y + arrivalPrice Y ℓ q₁ t z))/4
  have hε : 0 < ε := div_pos (sub_pos.mpr h) (by norm_num)
  let B := ‖w 0‖ + ‖w' 0‖ + (‖x‖+1)
  have hl' : 0 < (l:ℝ) := by exact_mod_cast hl
  obtain ⟨η,hη,hm⟩ := rational_modulus hX.2.1 hX.1 (hX.2.2 0 t) B hl' hε
  obtain ⟨δ,hδ,hn⟩ := rational_modulus hY.2.1 hY.1 (hY.2.2 0 t) B hl' hε
  obtain ⟨s,hs,h₂,h₃,h₄⟩ := trackGraph_near hu (lt_min hη hδ)
  obtain ⟨v,hv,h₆,h₇,h₈⟩ := trackGraph_near hu' (lt_min hη hδ)
  have ht' : |(s:ℝ)-v| ≤ min η δ := by
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp h₂).1,(abs_le.mp h₂).2,
      (abs_le.mp h₆).1,(abs_le.mp h₆).2]
  have hx : dist (w s) (w' v) ≤ min η δ := by
    rw [dist_comm] at h₃
    linarith only [h₃,h₇,dist_triangle (w s) x (w' v)]
  have hg : ‖x‖+1 ≤ B := le_add_of_nonneg_left (by positivity)
  have h₉ := hw.cross_transfer hX hY hℓ he q₁ (hl.le.trans hs.1) (hb.trans hs.1) (hs.2.trans ht)
  have h₁₀ := hz.cross_transfer hY hX hℓ he.symm p₁ (hl.le.trans hv.1) (hb.trans hv.1) (hv.2.trans ht)
  have hs' : (l:ℝ) ≤ s := by exact_mod_cast hs.1
  have hv' : (l:ℝ) ≤ v := by exact_mod_cast hv.1
  have h₁₁ := hw.cross_modulus hX.1 hX.2.1 hℓ hm hl' hη hs' hv' (hs.2.trans ht) (hv.2.trans ht)
    (le_min_iff.mp ht').1 (by unfold B; linarith [norm_nonneg (w' 0),norm_nonneg x])
    (h₄.trans hg) (h₈.trans hg) (le_min_iff.mp hx).1
  have h₁₂ := hz.cross_modulus hY.1 hY.2.1 hℓ hn hl' hδ hv' hs' (hv.2.trans ht) (hs.2.trans ht)
    ((abs_sub_comm _ _).trans_le (le_min_iff.mp ht').2)
    (by unfold B; linarith [norm_nonneg (w 0),norm_nonneg x])
    (h₈.trans hg) (h₄.trans hg) ((dist_comm _ _).trans_le (le_min_iff.mp hx).2)
  unfold ε at h₁₁ h₁₂
  linarith only [h,h₉,h₁₀,h₁₁,h₁₂]

end FPP3
