module

public import FPP3.Indices.CommonOrigin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Centers that realize a sharp asymptotic slope

Apply the counting estimate after subtracting the candidate slope. No
continuity, compact dynamical system or invariant measure is needed.
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

/-- Upper growth up to an additive constant on the logarithmic scale. -/
def HasUpperSlope (F : ℝ → ℝ) (b : ℝ) : Prop :=
  ∃ T C : ℝ, 0 ≤ C ∧ ∀ x y : ℝ, T ≤ x → x ≤ y → F y - F x ≤ b*(y-x)+C

def SharpSlope (F : ℝ → ℝ) (κ : ℝ) : Prop :=
  (∀ b : ℝ, κ < b → HasUpperSlope F b) ∧
  ∀ b : ℝ, b < κ → ¬ HasUpperSlope F b

theorem SharpSlope.centered (h : SharpSlope F κ) :
    SharpSlope (fun x => F x - κ*x) 0 := by
  constructor
  · intro b hb
    obtain ⟨T,C,hC,hF⟩ := h.1 (κ+b) (by linarith)
    exact ⟨T,C,hC,fun x y hx hy => by linarith only [hF x y hx hy]⟩
  rintro b hb ⟨T,C,hC,hF⟩
  exact h.2 (κ+b) (by linarith)
    ⟨T,C,hC,fun x y hx hy => by linarith only [hF x y hx hy]⟩

theorem long_interval (h : SharpSlope F 0) (hδ : 0 < δ) (hD : 0 < D) :
    ∃ u v : ℝ, D ≤ u ∧ D ≤ v-u ∧ -δ*(v-u) ≤ F v - F u := by
  obtain ⟨T,C,hC,hF⟩ := h.1 1 zero_lt_one
  have hh := h.2 (-δ) (neg_lt_zero.mpr hδ)
  unfold HasUpperSlope at hh
  push Not at hh
  obtain ⟨u,v,hu,huv,hl⟩ := hh (max T D) (C + (1+δ)*D) (by positivity)
  have he := hF u v ((le_max_left _ _).trans hu) huv
  have hg : D ≤ v-u := by
    apply (mul_le_mul_iff_right₀ (show 0 < 1+δ by positivity)).mp
    linarith only [he,hl]
  exact ⟨u,v,(le_max_right _ _).trans hu,hg,by
    linarith only [hl,hC,mul_pos (show 0 < 1+δ by positivity) hD]⟩

theorem slopeAllowance_antitone : Antitone slopeAllowance := by
  apply antitone_nat_of_succ_le
  intro i
  unfold slopeAllowance
  rw [timeMesh_succ]
  linarith only [sq_nonneg (timeMesh i)]

theorem central_interval (h : SharpSlope F 0)
    {T C : ℕ → ℝ} (hC : ∀ i, 0 ≤ C i)
    (hF : ∀ i, ∀ x y, T i ≤ x → x ≤ y → F y - F x ≤ slopeAllowance i * (y-x) + C i)
    (n : ℕ) :
    ∃ x : ℝ, (n:ℝ) ≤ x ∧ ∀ i ≤ n, ∀ t : ℝ, |t| ≤ (n:ℝ) →
      |F (x+t) - F x| ≤ timeMesh i * (|t|+1) + C i := by
  have hlarge : ∀ᶠ D : ℝ in atTop, ∀ i ∈ Finset.range (n+1), T i ≤ D ∧ C i ≤ slopeAllowance i*D := by
    apply (eventually_all_finite (Finset.range (n+1)).finite_toSet).mpr
    intro i _
    filter_upwards [eventually_ge_atTop (T i),eventually_ge_atTop (C i / slopeAllowance i)]
      with D h₁ h₂
    exact ⟨h₁,by rw [mul_comm]; exact (div_le_iff₀ (slopeAllowance_pos i)).mp h₂⟩
  obtain ⟨D,h₁,h₂,hD⟩ :=
    ((eventually_gt_atTop (0:ℝ)).and ((eventually_ge_atTop (3*(n:ℝ))).and hlarge)).exists
  obtain ⟨u,v,hu,huv,havg⟩ := long_interval h (slopeAllowance_pos n) h₁
  have hp := h₁.trans_le huv
  have h' (i) (hi : i < n+1) := hD i (Finset.mem_range.mpr hi)
  obtain ⟨x,hx,hx',hg⟩ := common_origin F C (n+1) (sub_pos.mp hp)
    (fun i hi => ⟨hC i,(h' i hi).2.trans (mul_le_mul_of_nonneg_left huv
      (slopeAllowance_pos i).le)⟩)
    (fun i hi a b ha hab _ => hF i a b ((h' i hi).1.trans (hu.trans ha)) hab)
    (fun i hi => (mul_le_mul_of_nonneg_right
      (neg_le_neg (slopeAllowance_antitone (Nat.le_of_lt_succ hi))) hp.le).trans havg)
  refine ⟨x,by linarith only [hx,h₁,h₂,hu,huv],?_⟩
  intro i hi t ht
  have he := abs_le.mp ht
  have hf := hg i (Nat.lt_succ_of_le hi) (x+t)
    ⟨by linarith only [he.1,hx,h₂,huv],by linarith only [he.2,hx',h₂,huv]⟩
  rwa [add_sub_cancel_left] at hf

end FPP3
