module

public import FPP3.Braids.IncomingVisit
public import FPP3.Braids.BandPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting a subinterval by the Hölder bound
-/

@[expose] public section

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


def incomingMesh (r : ℚ) (k N : ℕ) : ℕ → ℚ :=
  uniformTimes (incomingStart r k) (incomingEnd r k) N

theorem incomingMesh_mem (r : ℚ) (k : ℕ) (hN : 0 < N) (hn : n ≤ N) :
    incomingMesh r k N n ∈ Icc (incomingStart r k) (incomingEnd r k) :=
  uniformTimes_mem (incoming_range r k).2.2.1 hN hn

theorem incomingMesh_step (r : ℚ) (k N n : ℕ) :
    (incomingMesh r k N (n+1):ℝ) - (incomingMesh r k N n:ℝ) = 1/4/(N:ℝ) := by
  rw [← Rat.cast_sub,incomingMesh,uniformTimes_step,incomingEnd,add_sub_cancel_left]
  push_cast
  rfl

theorem incomingMesh_bracket (hN : 0 < N)
    (hs : s ∈ Icc (incomingStart r k) (incomingEnd r k)) :
    ∃ i : Fin N, s ∈ Icc (incomingMesh r k N i.val) (incomingMesh r k N (i.val+1)) := by
  let a := incomingStart r k
  let b := incomingEnd r k
  let u := ((b-a)/N)/8
  have ha : a < b := (incoming_range r k).2.2.1
  have hh : 0 < (b-a)/N := div_pos (sub_pos.mpr ha) (by positivity)
  have he : GuideSchedule a b u N :=
    ⟨ha,div_pos hh (by norm_num),hN,by unfold u;linarith,by unfold u;linarith⟩
  obtain ⟨n,hn,hu,hv⟩ := he.bracket hs
  exact ⟨⟨n,hn⟩,hu,hv⟩

theorem incomingMesh_fine (V : ℝ) (hσ : 0 < σ) :
    ∃ N : ℕ, 0 < N ∧ V * √(1/4/(N:ℝ)) ≤ σ/2 := by
  have hu : Tendsto (fun n : ℕ => 1/4/(n:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hh := hu.sqrt.const_mul V
  rw [Real.sqrt_zero,mul_zero] at hh
  exact ((eventually_gt_atTop 0).and
    (hh.eventually (ge_mem_nhds (show (0:ℝ) < σ/2 by positivity)))).exists

theorem incoming_inside (r : ℚ) (k : ℕ) :
    Icc (incomingStart r k) (incomingEnd r k) ⊆ Icc (-2:ℚ) 0 :=
  Icc_subset_Icc ((show (-2:ℚ) ≤ -3/2 by norm_num).trans (incoming_range r k).1)
    ((incoming_range r k).2.2.2.trans (by norm_num))

theorem TrackHolder.incoming {V : ℝ} (h : TrackHolder (-2) 0 V w)
    (hv : 0 ≤ V) (hf : V*√(1/4/(N:ℝ)) ≤ σ/2) (hN : 0 < N) (hn : n < N)
    (hs : s ∈ Icc (incomingMesh r k N n) (incomingMesh r k N (n+1)))
    (ht : t ∈ Icc (incomingMesh r k N n) (incomingMesh r k N (n+1))) :
    dist (w s) (w t) ≤ σ/2 := by
  have he := (Icc_subset_Icc (incomingMesh_mem r k hN hn.le).1
    (incomingMesh_mem r k hN hn).2).trans (incoming_inside r k)
  refine (h _ (he hs) _ (he ht)).trans ((mul_le_mul_of_nonneg_left
    (Real.sqrt_le_sqrt ?_) hv).trans hf)
  rw [← incomingMesh_step r k N n]
  have hs' : (incomingMesh r k N n:ℝ) ≤ s ∧ (s:ℝ) ≤ incomingMesh r k N (n+1) :=
    ⟨by exact_mod_cast hs.1,by exact_mod_cast hs.2⟩
  have ht' : (incomingMesh r k N n:ℝ) ≤ t ∧ (t:ℝ) ≤ incomingMesh r k N (n+1) :=
    ⟨by exact_mod_cast ht.1,by exact_mod_cast ht.2⟩
  exact abs_le.mpr ⟨by linarith,by linarith⟩

end FPP3
