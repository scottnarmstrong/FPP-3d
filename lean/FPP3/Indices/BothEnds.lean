module

public import FPP3.Indices.LogProfile
public import FPP3.Indices.SlopeCenters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# From logarithmic increments to power laws at both ends
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A B : ℝ → ℝ} {M c : ℝ} {p : ℕ → ℝ} {τ : ℕ → ℕ}

def PowerAtBothEnds (A : ℝ → ℝ) (κ : ℝ) : Prop :=
  Tendsto (fun t => log (A t) / log t) atTop (𝓝 κ) ∧
  Tendsto (fun t => log (A t) / log t) (𝓝[>] 0) (𝓝 κ)

def LogApproximation (A : ℝ → ℝ) (κ : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧
    ∀ t : ℝ, 0 < t → |log (A t) - κ*log t| ≤ ε*|log t| + C

theorem LogApproximation.limit (h : LogApproximation B κ)
    {l : Filter ℝ} (hpos : ∀ᶠ t in l, 0 < t)
    (ht : Tendsto (fun t => |log t|) l atTop) :
    Tendsto (fun t => log (B t) / log t) l (𝓝 κ) := by
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  obtain ⟨C,hC,hb⟩ := h (ε/2) (by positivity)
  filter_upwards [hpos,ht.eventually (eventually_gt_atTop (C/(ε/2)))] with t h₁ h₂
  have hp : (0:ℝ) < |log t| := lt_of_le_of_lt (by positivity) h₂
  have hc := (div_lt_iff₀ (half_pos hε)).mp h₂
  have hx : log (B t) / log t - κ = (log (B t) - κ*log t) / log t := by
    rw [sub_div,mul_div_cancel_right₀ _ (abs_pos.mp hp)]
  rw [Real.dist_eq,hx,abs_div,div_lt_iff₀ hp]
  linarith only [hb t h₁,hc]

theorem LogApproximation.ends (h : LogApproximation B κ) : PowerAtBothEnds B κ := by
  refine ⟨h.limit (eventually_gt_atTop 0)
    (tendsto_atTop_mono (fun _ => le_abs_self _) tendsto_log_atTop),
    h.limit self_mem_nhdsWithin (tendsto_atTop.2 fun b => ?_)⟩
  filter_upwards [tendsto_log_nhdsGT_zero.eventually (eventually_le_atBot (-b))] with t ht
  linarith only [ht,neg_le_abs (log t)]

/-- Pointwise convergence of the rescaled amplitude suffices. -/
theorem SlopeCenters.limit (h : SlopeCenters (logProfile A) κ p)
    (hA : ∀ t, M ≤ t → 0 < A t) (hτ : StrictMono τ)
    (hB : ∀ t, 0 < t → 0 < B t)
    (hlim : ∀ t : ℝ, 0 < t → Tendsto (fun j => A (t * exp (p (τ j))) / A (exp (p (τ j))))
      atTop (𝓝 (B t))) : LogApproximation B κ := by
  intro ε hε
  obtain ⟨C,hC,hh⟩ := h.2 ε hε
  refine ⟨C,hC,?_⟩
  intro t ht
  have h₁ : Tendsto (fun j => exp (p (τ j))) atTop atTop :=
    tendsto_exp_atTop.comp (h.1.comp hτ.tendsto_atTop)
  have h₂ := ((hlim t ht).log (hB t ht).ne').sub (tendsto_const_nhds (x := κ*log t))
  refine le_of_tendsto h₂.abs ?_
  filter_upwards [hτ.tendsto_atTop.eventually (hh (log t)),
    h₁.eventually (eventually_ge_atTop M),
    h₁.eventually (eventually_ge_atTop (M/t))] with j hj hm hm'
  have hm'' := (div_le_iff₀ ht).mp hm'
  rw [mul_comm] at hm''
  simp only [logProfile,exp_add,exp_log ht,mul_comm (exp (p (τ j))) t] at hj
  rwa [log_div (hA _ hm'').ne' (hA _ hm).ne']

end FPP3
