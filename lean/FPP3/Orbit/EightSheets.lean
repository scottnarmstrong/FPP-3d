module

public import FPP3.Orbit.TurningExponent
public import FPP3.Orbit.RatioExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An eight-sheet sufficient condition for the proposed value 7/29
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {u : ℝ} {e : Pt 2}

/-- This condition is open. It compares a mean computed from four
independent unit sheets with the analogous mean after one doubling. -/
def EightSheetTurn (V : ℝ → ProbabilityMeasure RealField) : Prop :=
  ∀ Q, ReachedSheet V Q →
    let x := fourSheetRatio Q
    let y := fourSheetRatio (doubleSheet Q)
    (y^29 < 128 → x < y) ∧ (128 < y^29 → y < x)

theorem EightSheetTurn.turn (h : EightSheetTurn V) (hs : SheetDynamics V) :
    TurningAt V ((2:ℝ)^((7:ℝ)/29)) := by
  have ht := log_pos (by norm_num : (1:ℝ) < 2)
  have he : ((2:ℝ)^((7:ℝ)/29))^29 = 128 := by
    apply (seven_of_power (by positivity)).mp
    rw [log_rpow (by norm_num : (0:ℝ) < 2),mul_div_cancel_right₀ _ ht.ne']
  intro Q hQ
  have hp := (hs.step (hs.step hQ).1).2.2
  obtain ⟨hl,hu⟩ := h Q hQ
  rw [← he] at hl hu
  exact ⟨fun hlt => hl (pow_lt_pow_left₀ hlt hp.le (by decide)),
    fun hlt => hu (pow_lt_pow_left₀ hlt (by positivity) (by decide))⟩

/-- All probabilistic assumptions on the continuum model are the same
as for the unconditional comparison bounds. The extra eight-sheet
inequality is a hypothesis, and has not been proved. -/
theorem seven_of_eight_sheet_turn (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hw : ∀ (u : ℝ) (hu : 0 < u),
      NormalizedDirection (P.map W) f (fun z => σ z / u) →
      EightSheetTurn (realFluctuationLaw (Bridge.isWhiteNoise_id_map hW) hf
        (hσ.continuous.div_const u) (div_pos ha hu) (response_bounds_div hb hu))) :
    ∀ g : Pt 2, ‖g‖ = 1 →
      Tendsto (fun n => log (passageAmplitude P W f σ g n) / log n)
        atTop (𝓝 ((7:ℝ)/29)) := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,hc,hc₀,hc₁,hh⟩ := common_axis_limits
  obtain ⟨T,u,hu,hT,hN,hp,h⟩ := hh hμ hpos hrad hf hI hσ ha hb hder hsign
  have hβ : (1:ℝ)/3-ε < 1 := by linarith only [hε]
  have hd := h.sheet_dynamics hp hK hc₀ hc₁ hβ (fun Q hQ =>
    SpaceTimeLimits.zoom hμ hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) hT hp h hQ (by norm_num : (0:ℝ) < 2))
  have ha' := h.ancestors hd (fun Q hQ =>
    SpaceTimeLimits.zoom hμ hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) hT hp h hQ (by norm_num : (0:ℝ) < 1/2))
  obtain ⟨_,_,_,hlim,_⟩ := h.turning_exponent hp hT hc hK hc₀ hc₁ hβ hd ha'
    ((hw u hu hN).turn hd)
  rw [log_rpow (by norm_num : (0:ℝ) < 2),mul_div_cancel_right₀ _
    (log_pos (by norm_num : (1:ℝ) < 2)).ne'] at hlim
  exact fun g hg => physical_exponent hW hrad hf hσ.continuous ha hb hg hu hT hp hlim

end FPP3
