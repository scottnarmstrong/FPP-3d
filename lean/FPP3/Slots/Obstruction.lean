module

public import FPP3.Slots.Reach
public import FPP3.Scale.Marked
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The obstruction at a single sufficiently separated pair of scales
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

theorem SlowLaw.grid_obstruction :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ (ν : ProbabilityMeasure RationalField) (ρ : ℝ),
      SlowBase ν ρ → ∀ n r : ℕ, L*r ≤ n → 16 ≤ r → 100*(n+1) ≤ 2^r →
      let M := (2:ℕ)^(1099*n/50)
      let Q := (2:ℕ)^r
      let S := (Q:ℝ)*2^n
      let R := (Q:ℝ)*Real.sqrt ((M:ℝ)*2^n)
      ∀ (W : ℕ) (g : SlotGrid) {H ε ζ Λ θ δ : ℝ},
      128 ≤ W → W ≤ Q → g.W = (W:ℚ) → (∀ x ∈ g.grid, dist x 0 ≤ R) →
      PortalScale g.W H ε ζ Λ θ → 2 ≤ Real.sqrt (Λ*H) →
      16/(Q:ℝ) ≤ unitTail ν H → 0 < δ → δ ≤ 1/(W:ℝ)^60 →
      SlowFastCrossing ν H ε ζ δ Λ →
      (∀ z, ν.toMeasure.real {u | ¬PortalRegular u g.W z H θ} ≤ δ) →
      (Measure.pi (fun _ : Fin M => ν.toMeasure)).real
        {X | ¬SlotSafe X g.grid g.W H S} ≤ 1/(M:ℝ) → False := by
  obtain ⟨L,hL,hno⟩ := marked_incompatible
  refine ⟨L,hL,?_⟩
  intro ν ρ hν n r hn hr hq M Q S R W g H ε ζ Λ θ δ hW hWQ he hG hs hr' hp hd hd' hf ht hu
  have hn' : 1 ≤ n := by
    have := (Nat.mul_le_mul_right r hL).trans hn
    omega
  have hM : 4 ≤ M := Nat.pow_le_pow_right (n := 2) (by decide) (by omega : 2 ≤ 1099*n/50)
  have hQ : 100 ≤ Q := by omega
  have hw : (128:ℝ) ≤ W := by exact_mod_cast hW
  have hwq : (W:ℝ) ≤ Q := by exact_mod_cast hWQ
  have h₁ : (1:ℝ) ≤ Q := by linarith
  have hp' : 0 < unitTail ν H := lt_of_lt_of_le (by positivity) hp
  have hδ : δ ≤ 1 / 2 := hd'.trans (one_div_le_one_div_of_le (by norm_num)
    ((show (2:ℝ) ≤ W by linarith).trans (le_self_pow₀ (by linarith) (by decide))))
  let C := fun z => Classical.choice (hν.chain_exists hs hd hδ hf hp' z)
  have hpow : (1:ℝ) ≤ 2^n := one_le_pow₀ (by norm_num)
  have hS : (Q:ℝ) ≤ S := le_mul_of_one_le_right (by positivity) hpow
  have hR : (W:ℝ) ≤ R := by
    have hm : (1:ℝ) ≤ M := by exact_mod_cast (show 1 ≤ M by omega)
    exact hwq.trans (le_mul_of_one_le_right (by positivity) (Real.one_le_sqrt.mpr (one_le_mul_of_one_le_of_one_le hm hpow)))
  let A := markGrid hW hR
  have hH : 3 * H ≤ S := by
    have he' : (g.W:ℝ) = W := by rw [he]; simp
    linarith only [hs.large,hs.height,hwq,hS,he']
  obtain ⟨Z,hZ,m,hm,ha⟩ := A.select_tags C hQ hW hWQ hM he hG hH hr' hp hd hd' ht hu
  refine hno n r hn hr hq A ν.toMeasure m hWQ he le_rfl hZ hu ha ?_
    (gscore := fun z => (C z).score) (Y := g.clip S)
    (fun z => (C z).score_meas) (fun z => (C z).score_bound h₁ hp)
    (fun z => (C z).score_zero hp') ?_ (g.clip_meas S) (SlotGrid.clip_bound (h₁.trans hS)) ?_
  · intro N u he' hb
    exact u.capacity C (by rw [he']; exact hm) hQ hp hb
  · intro z z' hne
    exact (C z).score_orthogonal (C z') hν.spatial hp' (m.apart z z' hne)
  rintro ⟨i,z⟩ w h₁' h₂ h₃
  dsimp only
  rw [hm z]
  exact (C z).test_score (h₁.trans hS) i w h₁' h₂ h₃

end FPP3
