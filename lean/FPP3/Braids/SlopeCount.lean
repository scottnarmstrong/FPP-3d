module

public import FPP3.Braids.AffineWindows
public import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting large slope spreads under ordered perturbations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]


def SlopeSpread (S : ℝ → Prop) (κ : ℝ) : Prop :=
  ∃ x y : ℝ, S x ∧ S y ∧ x + κ ≤ y

theorem slope_count {S : ι → ℝ → Prop} (J : Finset ι) (hκ : 0 < κ)
    (h : ∀ i ∈ J, SlopeSpread (S i) κ)
    (hs : ∀ i ∈ J, ∀ j ∈ J, i < j → ∀ x y, S i x → S j y → y ≤ x+κ/2)
    (hr : s ≤ t) (hb : ∀ i ∈ J, ∀ x, S i x → x ∈ Icc s t) :
    (J.card:ℝ)*(κ/2) ≤ t-s := by
  induction J using Finset.induction_on_max generalizing s with
  | empty => simpa using sub_nonneg.mpr hr
  | insert j J hj ih =>
    have hj' : j ∉ J := fun h' => lt_irrefl _ (hj j h')
    have hj'' := Finset.mem_insert_self j J
    obtain ⟨x,y,hx,hy,hxy⟩ := h j hj''
    have hl := (hb j hj'' _ hx).1
    have hu := (hb j hj'' _ hy).2
    have hm : x+κ/2 ≤ t := by linarith
    have he := Finset.subset_insert j J
    have hp : (J.card:ℝ)*(κ/2) ≤ t-(x+κ/2) :=
      ih (fun i hi => h i (he hi))
        (fun i hi k hk => hs i (he hi) k (he hk)) hm (by
          intro i hi z hz
          have ho := hs i (he hi) j hj'' (hj i hi) z y hz hy
          exact ⟨by linarith,(hb i (he hi) _ hz).2⟩)
    rw [Finset.card_insert_of_notMem hj',Nat.cast_add,Nat.cast_one]
    linarith

omit [MeasurableSpace Ω₀] in
theorem slope_indicator {S : ι → ℝ → Prop} {A : ι → Set Ω₀} (J : Finset ι)
    (ω : Ω₀) (hκ : 0 < κ) (hR : 0 ≤ R)
    (h : ∀ i, ω ∈ A i → SlopeSpread (S i) κ)
    (hs : ∀ i j, i < j → ∀ x y, S i x → S j y → y ≤ x+κ/2)
    (hb : ∀ i x, S i x → |x| ≤ R) :
    (∑ i ∈ J, (A i).indicator (fun _ => (1:ℝ)) ω) ≤ 4*R/κ := by
  classical
  let L := J.filter (fun i => ω ∈ A i)
  have he : (∑ i ∈ J, (A i).indicator (fun _ => (1:ℝ)) ω) = (L.card:ℝ) := by
    simp [L,indicator]
  rw [he,le_div_iff₀ hκ]
  have hc := slope_count (S := S) L hκ
    (fun i hi => h i (Finset.mem_filter.mp hi).2) (fun i _ j _ => hs i j)
    (show -R ≤ R by linarith) (fun i _ x hx => abs_le.mp (hb i x hx))
  linarith

end FPP3
