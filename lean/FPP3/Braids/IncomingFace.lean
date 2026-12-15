module

public import FPP3.Braids.WitnessPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separated entrance and exit positions in original units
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
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}


def incomingFace (r t : ℚ) (k N n : ℕ) := worldTime r t (incomingMesh r k N n)

theorem incomingFace_strict (hr : 0 < r) (t : ℚ) (k : ℕ) (hN : 0 < N) :
    StrictMono (incomingFace r t k N) :=
  (worldTime_strict hr t).comp (uniformTimes_strict (incoming_range r k).2.2.1 hN)

theorem incomingFace_shell (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ)
    (hN : 0 < N) (hn : n ≤ N) :
    incomingFace r t k N n ∈ Icc (shellStart t true k) (shellStop t true k) := by
  obtain ⟨hl,hu⟩ := incoming_shell hk t
  obtain ⟨ha,hb⟩ := incomingMesh_mem r k hN hn
  have hh := (worldTime_strict hr t).monotone
  exact ⟨hl.trans (hh ha),(hh hb).trans hu⟩

theorem incomingFace_local (hr : 0 < r) (t : ℚ) (k : ℕ)
    (hN : 0 < N) (hn : n ≤ N) :
    localTime r t (incomingFace r t k N n) ∈ Icc (-3/2:ℚ) (-3/4) := by
  rw [incomingFace,localTime_world hr]
  exact Icc_subset_Icc (incoming_range r k).1 (incoming_range r k).2.2.2
    (incomingMesh_mem r k hN hn)

theorem WitnessPair.separated (h : WitnessPair X ℓ p₁ t z D K Γ)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hr : 0 < r) (hc : RegularScale ν X ℓ r t z L₀) (hL : 0 ≤ L₀)
    (hD : D ≤ localWidth ν r) (hK : K ≤ localGauge ν r)
    (he : X ∉ incomingClash ν hr k t z (visitBound L₀ 1) (visitAction L₀ 1) (2*σ))
    (hN : 0 < N) (hf : visitModulus L₀ 1 * √(1/4/(N:ℝ)) ≤ σ/2) :
    let W := localWidth ν r
    let pos := fun j i => Γ i (incomingFace r t k N j)
    ∃ i : Fin N, SpacedPair z (visitBound L₀ 1*W) (σ*W) (pos i.val) ∧
      SpacedPair z (visitBound L₀ 1*W) (σ*W) (pos (i.val+1)) := by
  have hw := h.incoming hx hν hℓ hr hc hL hD hK
  obtain ⟨hu,_,_,_,ha,_⟩ := hc.past hr
  have hW := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ)<r) hu
  obtain ⟨i,hi⟩ := separated_incoming hr (hx.1.in_local hν hr hu t z).2.1
    (hw true) (hw false) (localTrack_disjoint hr hW z ha le_rfl h.2) he hN hf
  have hh : incomingMesh r k N i.val ≤ incomingMesh r k N (i.val+1) :=
    (uniformTimes_strict (incoming_range r k).2.2.1 hN).monotone (Nat.le_succ _)
  have he' (n : ℕ) (hn : n ≤ N) (hs : incomingMesh r k N n ∈
      Icc (incomingMesh r k N i.val) (incomingMesh r k N (i.val+1))) :=
    spaced_local hW (fun p => (hw p).1 _ (incoming_inside r k (incomingMesh_mem r k hN hn)))
      (hi _ hs)
  exact ⟨i,he' _ i.isLt.le (left_mem_Icc.mpr hh),he' _ i.isLt (right_mem_Icc.mpr hh)⟩

end FPP3
