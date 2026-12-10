import KeelingClassical.Craig1957

set_option linter.style.header false

/-!
# Premise P2: the ¹³C/¹²C ratio is small

Source: IUPAC Commission on Isotopic Abundances and Atomic Weights
(CIAAW), *The isotopic composition of VPDB*, ciaaw.org, 20 December 2024
(reprinted by IUPAC, 23 December 2024):

  `R(¹³C/¹²C, VPDB) = 0.011 113 ± 0.000 022` (95 % confidence level),

based on ten studies, with Dunn et al. (2024), Rapid Communications in
Mass Spectrometry 38, e9773, https://doi.org/10.1002/rcm.9773, as the
"IUPAC Best Measurement".

The paper itself (Section 2.1) uses `R_std = 0.0111802`, the VPDB value of
Werner and Brand (2001), Rapid Communications in Mass Spectrometry 15,
501–519. The interval used below, `0.011091 ≤ R_VPDB ≤ 0.0111802`, contains
both values: the CIAAW interval and the paper's value.

By Craig's definition (`Craig1957.lean`), a sample with δ value `δ` has
`R_sample = R_VPDB (1 + δ/1000)`. Every δ value in the paper lies between
−50 ‰ and +10 ‰: fossil-fuel carbon (−28 ‰), the atmosphere (about
−8.7 ‰), the Keeling intercepts (−12.8 ‰ to −14.4 ‰), and the
non-fossil-fuel signatures (−8 ‰ to −13.12 ‰).

This file proves:

* `R_of_craigDelta`: Craig's δ of `R_VPDB (1 + δ/1000)` is `δ`, so that
  ratio is the sample ratio.
* `ratio_small`: for every `R_VPDB` from 0.011091 to 0.0111802 and every
  `δ` in [−50 ‰, +10 ‰], `0 < R < 0.0113`. This covers every process
  ratio `R_s` and the net-flux ratio `R_I`: the measured intercepts
  (−12.789 ‰ to −14.444 ‰) lie in that range.

With `craig_ratio_vs_total` (`Craig1957.lean`) and keeling-lean's
`small_ratio_expansion`, the ratio ¹³C/(total carbon) and Craig's ratio
¹³C/¹²C differ by the factor `1 + R`, which is therefore between 1 and
1.0113 for all carbon in the paper. That is Premise P2, from a measured
value, with no new postulate.
-/

namespace KeelingClassical

/-- The sample ratio for δ value `δ` relative to standard `Rstd` is
`Rstd (1 + δ/1000)`: Craig's δ of that ratio is `δ`. -/
theorem R_of_craigDelta {Rstd : ℝ} (h : Rstd ≠ 0) (δ : ℝ) :
    craigDelta (Rstd * (1 + δ / 1000)) Rstd = δ := by
  unfold craigDelta
  field_simp
  ring

/-- For `R_VPDB` from 0.011091 (CIAAW 2024 lower limit) to 0.0111802
(Werner and Brand 2001, the paper's value) and every δ in [−50 ‰, +10 ‰],
the sample ratio is positive and below 0.0113. -/
theorem ratio_small {Rstd δ : ℝ} (h1 : 0.011091 ≤ Rstd) (h2 : Rstd ≤ 0.0111802)
    (h3 : -50 ≤ δ) (h4 : δ ≤ 10) :
    0 < Rstd * (1 + δ / 1000) ∧ Rstd * (1 + δ / 1000) < 0.0113 := by
  have ha : (0.95 : ℝ) ≤ 1 + δ / 1000 := by linarith
  have hb : 1 + δ / 1000 ≤ (1.01 : ℝ) := by linarith
  constructor
  · exact mul_pos (by linarith) (by linarith)
  · calc Rstd * (1 + δ / 1000) ≤ 0.0111802 * 1.01 :=
          mul_le_mul h2 hb (by linarith) (by norm_num)
      _ < 0.0113 := by norm_num

end KeelingClassical
