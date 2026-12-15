module

public import FPP3.Braids.ProfileCancellation
public import FPP3.Braids.VectorSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exclusion of a critical limiting law in two transverse dimensions
-/

public section

open MeasureTheory ProbabilityTheory Filter
namespace FPP3
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {ν : ProbabilityMeasure RationalField}


theorem MomentLimit.impossible (hν : MomentLimit ν) : False := by
  have he := transverseAxis_unit 0
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := hν.positive_sites he
  obtain ⟨γ,hγ,hp,ho⟩ := hh (1/5) 3 (by norm_num) (by norm_num) (by norm_num)
  have hc := hp.signed_small hν (by norm_num) hγ he hs (hs.trans hst).le hε
  obtain ⟨n,hn,hn'⟩ := (hc.and_eventually ho).exists
  exact hn hn'

end FPP3
