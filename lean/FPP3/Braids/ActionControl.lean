module

public import FPP3.Braids.ResidualMesh
public import FPP3.Braids.BlockEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One envelope controls all subinterval actions and square-root moduli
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
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


def TrackHolder (a b : ℚ) (R : ℝ) (w : RationalTrajectory) : Prop :=
  ∀ l ∈ Icc a b, ∀ m ∈ Icc a b, dist (w l) (w m) ≤ R * √|(l:ℝ)-m|

theorem action_holder (h : LinearEnvelope X a b K) (hab : a ≤ b)
    (hK : 0 ≤ K) (hT : (b:ℝ)-a ≤ T) (hw : TracksIn a b B w)
    (hd : ActionLe X w (Icc a b) a b D) : TrackHolder a b (actionModulus T K B D) w := by
  have ht : 0 ≤ (b:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hab)
  have ha := left_mem_Icc.mpr hab
  have hb := right_mem_Icc.mpr hab
  have hm {d e : ℚ} := action_modulus (d := d) (e := e) h hK (ht.trans hT) hT (Subset.refl _) ha hb (hw _ ha) hd
  intro l hl m hm'
  rcases le_total l m with he|he
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast he : (l:ℝ) ≤ m))]
    exact hm hl hm' he
  rw [dist_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast he : (m:ℝ) ≤ l))]
  exact hm hm' hl he

theorem bounded_link_lower (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hw : TracksIn a b B w) (hc : a ≤ c) (hcd : c ≤ d) (hd : d ≤ b) :
    -(K*(1+2*B)) ≤ linkCost X w c d := by
  have hab := (hc.trans hcd).trans hd
  have ht : 0 ≤ (b:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hab)
  refine le_trans ?_ (h.potential hK ht le_rfl hc hcd hd w le_rfl)
  linarith only [mul_le_mul_of_nonneg_left (hw c ⟨hc,hcd.trans hd⟩) hK,
    mul_le_mul_of_nonneg_left (hw d ⟨hc.trans hcd,hd⟩) hK]

theorem action_subinterval_bound (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hw : TracksIn a b B w) (hD : ActionLe X w (Icc a b) a b D)
    (hc : a ≤ c) (hcd : c ≤ d) (hd : d ≤ b) :
    ActionLe X w (Icc c d) c d (D+2*(K*(1+2*B))) := by
  have hab := (hc.trans hcd).trans hd
  obtain ⟨p,hp,hf⟩ := (actionLe_interval_iff hab).mp hD
  have hl := (bounded_link_lower h hK hw le_rfl hc (hcd.trans hd)).trans
    (budget_link hf (left_mem_Icc.mpr hab) ⟨hc,hcd.trans hd⟩ hc)
  have hr := (bounded_link_lower h hK hw (hc.trans hcd) hd le_rfl).trans
    (budget_link hf ⟨hc.trans hcd,hd⟩ (right_mem_Icc.mpr hab) hd)
  exact actionLe_of_budget ⟨p,by linarith only [hp,hl,hr],
    fitsBudget_mono hf (Icc_subset_Icc hc hd)⟩

end FPP3
