import Keeling

set_option linter.style.header false

/-!
# Craig (1957): the definition of δ

Source: H. Craig, *Isotopic standards for carbon and oxygen and correction
factors for mass-spectrometric analysis of carbon dioxide*, Geochimica et
Cosmochimica Acta 12 (1957) 133–149,
https://doi.org/10.1016/0016-7037(57)90024-8

Page 136: "δ is the per mil isotopic ratio enrichment in a sample relative
to the standard", with

  `δ(‰) = [R_sample / R_std − 1] × 1000`,

and, for carbon, `R₁₃ = C¹³/C¹²`. Keeling (1958, page 323) uses the same
function and cites Craig (1957) and McKinney et al. (1950).

keeling-lean writes δ as `Keeling.dlin R x13 x = 1000 (x13 / (R x) − 1)`,
where `x13` is the ¹³C mass and `x` the carbon mass.

This file proves:

* `dlin_eq_craigDelta`: `dlin R x13 x` is Craig's δ with sample ratio
  `x13 / x` and standard ratio `R`. Same formula, no change.
* `craig_ratio_vs_total`: Craig's ratio ¹³C/¹²C equals the ratio
  ¹³C/(¹²C + ¹³C) times `(1 + ¹³C/¹²C)`. The two ratios differ by exactly
  that factor, whose size is set by ¹³C/¹²C (about 0.011 for carbon).
  This is the step the paper's Premise P2 (small ratio) covers, and
  keeling-lean's `small_ratio_expansion` gives its relative size exactly.

No new postulate enters: δ in keeling-lean is Craig's δ.
-/

namespace KeelingClassical

open Keeling

/-- Craig (1957), page 136: `δ(‰) = [R_sample / R_std − 1] × 1000`. -/
noncomputable def craigDelta (Rsample Rstd : ℝ) : ℝ := (Rsample / Rstd - 1) * 1000

/-- keeling-lean's `dlin` is Craig's δ with sample ratio `x13 / x`. -/
theorem dlin_eq_craigDelta (R x13 x : ℝ) :
    dlin R x13 x = craigDelta (x13 / x) R := by
  unfold dlin craigDelta
  rw [div_div, mul_comm x R]
  ring

/-- Craig's ratio `¹³C/¹²C` and the ratio `¹³C/(¹²C + ¹³C)` differ by
exactly the factor `1 + ¹³C/¹²C`. -/
theorem craig_ratio_vs_total {x12 x13 : ℝ} (h12 : x12 ≠ 0) (hsum : x12 + x13 ≠ 0) :
    x13 / x12 = x13 / (x12 + x13) * (1 + x13 / x12) := by
  fsr

end KeelingClassical
