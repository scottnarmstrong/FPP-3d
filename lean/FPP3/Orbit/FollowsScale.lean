module

public import FPP3.Orbit.SavingScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A uniform approximation principle for observations of subsequential laws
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

/-- F is observed at a physical scale and G in a subsequential limit. -/
def FollowsScale (V : ℝ → ProbabilityMeasure RealField)
    (F : ℝ → ℝ) (G : ProbabilityMeasure RealField → ℝ) : Prop :=
  ∀ (L : ℕ → ℝ) (Q : ProbabilityMeasure RealField), Tendsto L atTop atTop →
    Tendsto (fun j => V (L j)) atTop (𝓝 Q) → Tendsto (fun j => F (L j)) atTop (𝓝 (G Q))

variable {G : ProbabilityMeasure RealField → ℝ} {Y : ℕ → ProbabilityMeasure RealField → ℝ}

theorem SpaceTimeLimits.uniform_below (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hF : FollowsScale V F G) (hY : ∀ i, FollowsScale V (Y i ∘ V) (Y i))
    (hm : ∀ i j, i ≤ j → ∀ Q, Y i Q ≤ Y j Q)
    (ht : ∀ Q, IsScalingLimit V Q → Tendsto (fun j => Y j Q) atTop (𝓝 (G Q)))
    (he : 0 < ε) :
    ∃ k, (∀ᶠ n in atTop, F n ≤ Y k (V n) + ε) ∧
      ∀ Q, IsScalingLimit V Q → G Q ≤ Y k Q + ε := by
  suffices hh : ∃ k, ∀ᶠ n in atTop, F n ≤ Y k (V n) + ε by
    obtain ⟨k,hk⟩ := hh
    refine ⟨k,hk,?_⟩
    rintro Q ⟨L,hL,hQ⟩
    exact le_of_tendsto_of_tendsto (hF L Q hL hQ) ((hY k L Q hL hQ).add_const ε)
      (hL.eventually hk)
  by_contra hb
  simp only [eventually_atTop] at hb
  push Not at hb
  choose L hL hx using fun i : ℕ => hb i (i:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 _ hl
  have hh := hl.comp hτ.tendsto_atTop
  have hlim := hF (L ∘ τ) Q hh hQ
  obtain ⟨k,hk⟩ := ((ht Q ⟨L ∘ τ,hh,hQ⟩).eventually
    (lt_mem_nhds (sub_lt_self _ he))).exists
  have hc := (hY k (L ∘ τ) Q hh hQ).add_const ε
  obtain ⟨i,hi,hi'⟩ := ((hlim.eventually_lt hc (by linarith only [hk])).and
    (hτ.tendsto_atTop.eventually (eventually_ge_atTop k))).exists
  exact (hx (τ i)).not_ge (hi.le.trans (add_le_add_left (hm k _ hi' _) _))

theorem SpaceTimeLimits.follows_saving (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) (ht : 0 < t) :
    FollowsScale V (fun n => midpointSaving m (t*n) / A n)
      (fun Q => midpointSaving (limitBias Q) t) :=
  fun _ _ hL hQ => (h.saving_limit hK hc₀ hc₁ hβ hL hQ ht).2

end FPP3
