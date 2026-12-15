module

public import FPP3.Braids.GateTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring the signed optimizer on the coupled good event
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}


theorem gatedWinner_transfer {Y' : RationalField}
    (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y) (hh' : SameGateHat N j ℓ q p (-c₀) R d₀ X Y')
    (hX : RegularField X) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hd' : DepartureControl Y (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hY' : RegularField Y') (hd'' : DepartureControl Y' (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (e₀ : BraidSpace) (B : ℝ) :
    gatedWinner N j ℓ p q e₀ c₀ R d₀ B X = gatedPair N j ℓ p q e₀ c₀ R d₀ B (Y,Y') := by
  simp only [gatedWinner,gatedPair,signedWinner,leadSlope,Prod.fst_swap,Prod.snd_swap,
    mem_ofPred_eq,hh.gates,hh'.gates,hh.minimum_eq hX hY hN hj hℓ hd hd',
    hh'.minimum_eq hX hY' hN hj hℓ hd hd'',hh.slope_eq hX hY hN hj hℓ hd hd',
    hh'.slope_eq hX hY' hN hj hℓ hd hd'',← hh.cap,← hh'.cap]

def TransferOn (N j : ℕ) (D : RationalField → Prop) (F : RationalField → ℝ)
    (G : RationalField × RationalField → ℝ) (ν : ProbabilityMeasure RationalField) : Prop :=
  ∃ Q : Measure FieldTriple, LocalPair ν N j Q ∧
    ∀ᵐ z ∂Q, D z.1 → D z.2.1 → D z.2.2 → F z.1 = G z.2

theorem gated_transfer (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hℓ : 0 ≤ ℓ) (p q e₀ : BraidSpace) (R : ℝ) (hd : 0 < d₀) (B : ℝ) :
    ∀ᵐ c₀ : ℝ, TransferOn N j
      (fun X => DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
      (gatedWinner N j ℓ p q e₀ c₀ R d₀ B)
      (gatedPair N j ℓ p q e₀ c₀ R d₀ B) ν := by
  filter_upwards [gated_hat_coupling hν hN hj ℓ p q R hd] with c₀ hc
  obtain ⟨Q,hq,hu⟩ := hc
  refine ⟨Q,hq,?_⟩
  filter_upwards [hu,hq.1.quasiMeasurePreserving.ae hν.regular,
    hq.left.quasiMeasurePreserving.ae hν.regular,
    hq.right.quasiMeasurePreserving.ae hν.regular] with z hz hx hy hz'
  intro h₁ h₂ h₃
  exact gatedWinner_transfer hz.1 hz.2 hx hy hN hj hℓ h₁ h₂ hz' h₃ _ _

end FPP3
