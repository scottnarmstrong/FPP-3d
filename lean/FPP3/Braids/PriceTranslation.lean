module

public import FPP3.Braids.PriceStability
public import FPP3.Braids.TranslateRoute
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translating the time origin of an endpoint-price problem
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


noncomputable def translateTrack (o : ℚ) (w : RationalTrajectory) : RationalTrajectory :=
  fun l => w (l+o)

theorem translateTrack_in (o : ℚ) (h : TracksIn a b B w) :
    TracksIn (a-o) (b-o) B (translateTrack o w) := by
  intro l hl
  exact h _ ⟨(sub_le_iff_le_add).mp hl.1,(le_sub_iff_add_le).mp hl.2⟩

theorem translateTrack_action (o : ℚ) (hab : a ≤ b) (h : ActionLe X w (Icc a b) a b H) :
    ActionLe (translateRational o 0 X) (translateTrack o w)
      (Icc (a-o) (b-o)) (a-o) (b-o) H := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hab).mp h
  refine actionLe_of_budget ⟨fun l => p (l+o),?_,?_⟩
  · simpa only [sub_add_cancel] using hp
  intro l hl m hm hlm
  have he (t : ℚ) (ht : t ∈ Icc (a-o) (b-o)) : t+o ∈ Icc a b :=
    ⟨(sub_le_iff_le_add).mp ht.1,(le_sub_iff_add_le).mp ht.2⟩
  have hk := add_lt_add_left hlm o
  have hh : rationalCost X (l+o) (m+o) (w (l+o)) (w (m+o)) ≤ p (m+o) - p (l+o) := by
    rw [rationalCost_apply _ hk]
    exact hp' _ (he l hl) _ (he m hm) hk
  change (translateRational o 0 X) (rationalStep l m hlm)
    (w (l+o),w (m+o)) ≤ p (m+o) - p (l+o)
  rw [← rationalCost_apply _ hlm,translated_cost,add_zero,add_zero]
  exact hh

theorem translateTrack_near (o : ℚ) (hab : a ≤ b)
    (h : NearPrice X a b (endpointPrice a b G₀) B D τ₀ w) :
    NearPrice (translateRational o 0 X) (a-o) (b-o)
      (endpointPrice (a-o) (b-o) G₀) B D τ₀ (translateTrack o w) := by
  obtain ⟨hw,c,hc,h⟩ := h
  refine ⟨translateTrack_in o hw,c,translateTrack_action o hab hc,?_⟩
  intro z hz d hd
  have he : TracksIn a b D (fun t => z (t-o)) :=
    fun t ht => hz _ ⟨sub_le_sub ht.1 le_rfl,sub_le_sub ht.2 le_rfl⟩
  have hp := translated_action (sub_le_sub hab le_rfl) hd
  simp only [sub_add_cancel,add_zero] at hp
  simpa only [endpointPrice,translateTrack,sub_add_cancel] using h _ he d hp

theorem translateTrack_graph (o : ℚ) (l h : ℚ) (w : RationalTrajectory) :
    trackGraph (l-o) (h-o) (translateTrack o w) ⊆
      (fun p : ℝ × BraidSpace => (p.1+(o:ℝ),p.2)) ⁻¹' trackGraph l h w := by
  refine closure_minimal ?_ (isClosed_closure.preimage
    ((continuous_fst.add continuous_const).prodMk continuous_snd))
  rintro _ ⟨t,ht,rfl⟩
  have he : t+o ∈ Icc l h :=
    ⟨(sub_le_iff_le_add).mp ht.1,(le_sub_iff_add_le).mp ht.2⟩
  simpa only [Rat.cast_add] using! trackGraph_mem he w

end FPP3
