module

public import FPP3.Braids.BallExcursion
public import FPP3.Braids.DetourStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A short excursion outside a box cannot minimize passage time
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {z₁ : BraidSpace}


theorem kinetic_excursion (hu : 0 < u) (hv : 0 < v) (hH : 0 < H)
    (ht : 4*M*(u+v) ≤ H^2) (hx : dist x z ≤ H) (hy : dist y z ≤ H)
    (hw : 5*H/2 ≤ dist z₁ z) :
    kinetic (u+v) x y + 3*M < kinetic u x z₁ + kinetic v z₁ y := by
  have he : 3*H ≤ dist x z₁ + dist z₁ y := by
    linarith only [hx,hy,hw,dist_triangle z₁ x z,dist_triangle z₁ y z,dist_comm x z₁]
  have hs : dist x y ≤ 2*H := by
    linarith only [hx,hy,dist_triangle x z y,dist_comm z y]
  refine lt_of_lt_of_le ?_ (kinetic_sum_lower hu hv _ _ _)
  rw [kinetic,lt_div_iff₀ (by positivity),add_mul,div_mul_cancel₀ _ (by positivity)]
  nlinarith only [pow_le_pow_left₀ (by positivity) he 2,pow_le_pow_left₀ dist_nonneg hs 2,
    ht,sq_pos_of_pos hH]

theorem CylinderError.no_excursion (h : CylinderError X a b z (3*H) M)
    (hH : 0 < H) (hM : 0 ≤ M) (ht : 4*M*((b:ℝ)-a) ≤ H^2)
    (hY : GlobalEnvelope Y) (hle : FieldLe Y X)
    (he : SameSpatialActions (ball z (H/4))ᶜ Y X)
    (hab : a < b) (ha : dist (w a) z ≤ H/2) (hb : dist (w b) z ≤ H/2)
    (hw : ChordSlack Y a b 0 w) : ∀ i ∈ Icc a b, dist (w i) z ≤ 3*H := by
  by_contra hn
  obtain ⟨s,d,e,hs,hsd,hde,he',hl,hr,hd,hd',hf⟩ :=
    ball_excursion hY hab (hw a b le_rfl hab le_rfl) hH ha hb hn
  have hse := hsd.trans hde
  have hu := he.transfer hY hse hf (hw s e hs hse he')
  obtain ⟨C,D,hc,hD,hcd⟩ := actionLe_split hsd.le hde.le hu
  have hm := h.lower hs hsd (hde.le.trans he')
    (hl.trans (by linarith only [hH])) hd' hc
  have hm' := h.lower (hs.trans hsd.le) hde he' hd'
    (hr.trans (by linarith only [hH])) hD
  have hu' := h.upper hs hse he'
    (hl.trans (by linarith only [hH])) (hr.trans (by linarith only [hH]))
  have hv : rationalCost Y s e (w s) (w e) ≤ rationalCost X s e (w s) (w e) := by
    rw [rationalCost_apply _ hse,rationalCost_apply _ hse]
    exact hle _ _
  have h₁ : 0 < (d:ℝ)-s := sub_pos.mpr (by exact_mod_cast hsd)
  have h₂ : 0 < (e:ℝ)-d := sub_pos.mpr (by exact_mod_cast hde)
  have h₃ : (d:ℝ)-s+((e:ℝ)-d) ≤ (b:ℝ)-a := by
    linarith only [show (a:ℝ) ≤ s by exact_mod_cast hs,show (e:ℝ) ≤ b by exact_mod_cast he']
  have hh := kinetic_excursion h₁ h₂ hH
    ((mul_le_mul_of_nonneg_left h₃ (by positivity)).trans ht) hl hr hd
  rw [show (d:ℝ)-s+((e:ℝ)-d) = (e:ℝ)-s by ring] at hh
  unfold kineticLink at hm hm'
  linarith only [hcd,hm,hm',hu',hv,hh]

end FPP3
