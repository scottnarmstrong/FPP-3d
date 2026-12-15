module

public import FPP3.Braids.PriceContinuity
public import FPP3.Braids.SegmentAccuracy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing the face tolerances before the two guide strengths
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
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}


theorem PriceContinuity.face_accuracy
    (h : PriceContinuity ν X ℓ r t z (R+1) δ' ε)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (hδ : δ ≤ δ') (hη : η ≤ δ') (hη' : η ≤ 1)
    (ha : -2 ≤ localTime r t a) (hb : localTime r t b ≤ 0)
    (hx : ∀ i, dist (x₀ i) z ≤ R*localWidth ν r)
    (hy : ∀ i, dist (y₀ i) z ≤ R*localWidth ν r) :
    FaceAccuracy X ℓ a b x₀ y₀ (δ*(r:ℝ)) (η*localWidth ν r) (ε*localGauge ν r) := by
  intro i s hs x
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have he (u : ℚ) (hu : u ∈ Icc a b) :=
    Icc_subset_Icc ha hb (localTime_mem hr t hu)
  have he' (u : ℚ) (hu : u ∈ Icc a b) (y : BraidSpace) (hy' : dist y z ≤ R*localWidth ν r)
      (hs' : arcDuration s u ≤ δ*(r:ℝ)) (hx' : dist x y ≤ η*localWidth ν r) :
      |departurePrice X s x - departurePrice X u y| ≤ ε*localGauge ν r ∧
      ∀ p : BraidSpace, |arrivalPrice X ℓ p s x - arrivalPrice X ℓ p u y| ≤ ε*localGauge ν r := by
    refine h s u (he _ hs) (he _ hu) x y ?_ ?_ (hs'.trans (mul_le_mul_of_nonneg_right hδ hp.le))
      (hx'.trans (mul_le_mul_of_nonneg_right hη hW.le))
    · have hhh := hx'.trans (mul_le_mul_of_nonneg_right hη' hW.le)
      linarith only [hhh,hy',dist_triangle x y z]
    linarith only [hy',hW]
  constructor
  · intro hs' hx'
    have hh : (a:ℝ) ≤ s := by exact_mod_cast hs.1
    exact (he' a (left_mem_Icc.mpr (hs.1.trans hs.2)) _ (hx i)
      (by rwa [arcDuration,abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr hh)]) hx').2
  intro hs' hx'
  have hh : (s:ℝ) ≤ b := by exact_mod_cast hs.2
  exact he' b (right_mem_Icc.mpr (hs.1.trans hs.2)) _ (hy i)
    (by rwa [arcDuration,abs_of_nonneg (sub_nonneg.mpr hh)]) hx'

theorem face_tolerance (hε : 0 < ε) (hδ : 0 < δ') (C : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ δ' ∧ δ ≤ 1 ∧ C*δ^((1:ℝ)/10) ≤ ε := by
  let c := ε/(|C|+1)
  have hc : 0 < c := by unfold c; positivity
  let δ := min (min δ' 1) (c^10)
  have hd : 0 < δ := by unfold δ; positivity
  refine ⟨δ,hd,min_le_of_left_le (min_le_left _ _),min_le_of_left_le (min_le_right _ _),?_⟩
  have he := Real.rpow_le_rpow hd.le (show δ ≤ c^10 from min_le_right _ _)
    (by norm_num : (0:ℝ) ≤ 1/10)
  rw [← Real.rpow_natCast_mul hc.le,show ((10:ℕ):ℝ)*((1:ℝ)/10) = 1 by norm_num,
    Real.rpow_one] at he
  have hh : c*(|C|+1) = ε := div_mul_cancel₀ _ (by positivity)
  exact (mul_le_mul (show C ≤ |C|+1 by linarith only [le_abs_self C]) he
    (by positivity) (by positivity)).trans (by rw [mul_comm,hh])

end FPP3
