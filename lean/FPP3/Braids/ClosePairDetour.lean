module

public import FPP3.Braids.DetourPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pair of close paths forces an unusually cheap detour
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}

def closePair (a b : ℚ) (H D δ : ℝ) : Set (RationalField × RationalField) :=
  {V | ∃ w w', CloseTracks a b H δ w w' ∧
    ActionLe V.1 w (Icc a b) a b D ∧ ActionLe V.2 w' (Icc a b) a b D}

noncomputable def blockDiscount (k N : ℕ) : ℝ := -(gainFraction k * N / 4)

theorem gain_strict (hN : 0 < N) (hm : m ≤ k) (hε : 0 ≤ ε)
    (he : 8*(k:ℝ)*ε ≤ gainFraction k) (hD : 16*D ≤ gainFraction k * N) :
    2*D + N*(m*(2*ε)) - gainFraction m * N <
      blockDiscount k N + blockDiscount k N := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hl := mul_le_mul_of_nonneg_right (gainFraction_anti hm) hn.le
  have hh : 8*(m:ℝ)*ε ≤ gainFraction k :=
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (show (m:ℝ) ≤ k by exact_mod_cast hm) (by norm_num : (0:ℝ) ≤ 8)) hε).trans he
  unfold blockDiscount
  linarith only [hD,hl,mul_le_mul_of_nonneg_left hh hn.le,mul_pos (gainFraction_pos k) hn]

theorem closePair_detour (hτ : LargeBlocks τ N) (hN : 0 < N) (hm : 0 < m) (hk : m ≤ k)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε)
    (he : 8*(k:ℝ)*ε ≤ gainFraction k) (hD : 16*D ≤ gainFraction k * N)
    (hx : MiddleControl V.1 τ N m H δ ε) (hy : MiddleControl V.2 τ N m H δ ε)
    (ho : AllOpportunities τ N m H B V)
    (h : V ∈ closePair (τ 0) (τ N) H D δ) :
    ∃ S : Finset (Fin m), V ∈ cheapDetour τ N S H (blockDiscount k N) ∨
      V.swap ∈ cheapDetour τ N S H (blockDiscount k N) := by
  obtain ⟨w,w',hc,ha,hb⟩ := h
  have ht := hτ.1.monotone (Nat.zero_le N)
  have hl := left_mem_Icc.mpr ht
  have hr := right_mem_Icc.mpr ht
  have hw := hc.1 _ hl
  obtain ⟨S,v,hv⟩ := detour_from_opportunity hm hτ ho hw
    (actionLe_relax (budget_for_gain hD) ha)
  have hg := gain_strict hN hk hε he hD
  have hp := trailCost_total hτ hm hc hδ hε hx hy ha hb S
  refine ⟨S,?_⟩
  rcases lt_or_ge (detourPrice τ S V w v) (blockDiscount k N) with hd | hd
  · exact Or.inl ⟨w,v,hw,hc.1 _ hr,hd⟩
  refine Or.inr ⟨w',fun i => middleNodes w' (τ i.val) m,hc.2.1 _ hl,hc.2.1 _ hr,?_⟩
  change trailCost τ N S V.swap w' < _
  linarith only [hd,hv,hg,hp]

end FPP3
