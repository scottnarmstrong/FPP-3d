module

public import FPP3.Braids.IncomingMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A separated subinterval for two disjoint incoming paths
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


theorem separated_endpoint {V : ℝ} (hw : TrackHolder (-2) 0 V w)
    (hw' : TrackHolder (-2) 0 V w')
    (hv : 0 ≤ V) (hf : V*√(1/4/(N:ℝ)) ≤ σ/2) (hN : 0 < N) (hn : n < N)
    (hs : s ∈ Icc (incomingMesh r k N n) (incomingMesh r k N (n+1)))
    (ht : t ∈ Icc (incomingMesh r k N n) (incomingMesh r k N (n+1)))
    (hd : 2*σ < dist (w s) (w' s)) :
    σ ≤ dist (w t) (w' t) := by
  have he := dist_triangle (w s) (w t) (w' s)
  have he' := dist_triangle (w t) (w' t) (w' s)
  linarith only [he,he',hd,hw.incoming hv hf hN hn hs ht,hw'.incoming hv hf hN hn ht hs]

theorem separated_incoming (hr : 0 < r)
    (hx : GlobalEnvelope (localField ν hr t z X))
    (hw : LocalPathWindow (localField ν hr t z X) (-2) 0 L₀ 1 13 (visitBound L₀ 1) w)
    (hw' : LocalPathWindow (localField ν hr t z X) (-2) 0 L₀ 1 13 (visitBound L₀ 1) w')
    (hd : Disjoint (trackGraph (-2) 0 w) (trackGraph (-2) 0 w'))
    (he : X ∉ incomingClash ν hr k t z (visitBound L₀ 1) (visitAction L₀ 1) (2*σ))
    (hN : 0 < N) (hf : visitModulus L₀ 1 * √(1/4/(N:ℝ)) ≤ σ/2) :
    ∃ i : Fin N, ∀ s ∈ Icc (incomingMesh r k N i.val) (incomingMesh r k N (i.val+1)),
      σ ≤ dist (w s) (w' s) := by
  let a := incomingStart r k
  let b := incomingEnd r k
  have hab : a < b := (incoming_range r k).2.2.1
  have hs : -2 ≤ a := (incoming_inside r k (left_mem_Icc.mpr hab.le)).1
  have hu : b ≤ 0 := (incoming_inside r k (right_mem_Icc.mpr hab.le)).2
  have hh : ¬ ∀ s ∈ Icc a b, dist (w s) (w' s) ≤ 2*σ := by
    intro h
    exact he (mem_clashTest hx hab (fun _ hl => hw.1 _ (incoming_inside r k hl))
      (fun _ hl => hw'.1 _ (incoming_inside r k hl)) (hw.2.2 _ _ hs hab.le hu).1
      (hw'.2.2 _ _ hs hab.le hu).1
      (hd.mono (trackGraph_mono hs hu _) (trackGraph_mono hs hu _)) h)
  push Not at hh
  obtain ⟨s,hs',hd'⟩ := hh
  obtain ⟨i,hi⟩ := incomingMesh_bracket hN hs'
  exact ⟨i,fun _ ht => separated_endpoint hw.2.1 hw'.2.1 (visitModulus_nonneg _ _) hf hN
    i.isLt hi ht hd'⟩

end FPP3
