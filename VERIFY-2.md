# Verification checklist: Keeling intercept paper (part 2 of 2)

This is the second half of the checklist. `VERIFY-1.md` holds the header,
the three kinds of item, the Symbols table, Part 1 (M1-M8) and Part 2
(D1-D6). Items cited across the two files are the items defined there.
Every symbol is defined in the Symbols table of `VERIFY-1.md`. All Lean
names below are in namespace `Keeling` (keeling-lean commit `fd8f51d`), in
`Keeling/Partition.lean`, `Keeling/DeltaCN.lean`,
`Keeling/FossilFraction.lean` and `Keeling/ResidenceTime.lean`.
Reference numbers [n] are the paper's reference list.

## Part 3. The fossil fraction (MATH, keeling-lean)

**M9. Eq. (17): `f` increases with `δ_N`.** `fFrac δ_I δ_F δ_N =
(δ_I − δ_N)/(δ_F − δ_N)`; when `δ_F < δ_I`, it is strictly increasing in
`δ_N`. An upper bound on `δ_N` is therefore an upper bound on `f`.
`fFrac`, `f_monotone_in_dCN`

**M10. Lemma 5: `δ_N` from measured quantities.** From
`d(C δ_atm)/dt = F_F δ_F + F_N δ_N` and `F_N ≠ 0`,
`δ_N = (d(C δ_atm)/dt − F_F δ_F)/F_N`. `dCN_direct`. The gross
non-fossil-fuel fluxes do not enter; removal fractionation cancels in each
origin pool's net (D5).

**M11. Proposition 6: `δ_N = −13.12 ‰` at 2025 values.** Inputs O4:
`907 × (−0.0300) + (−8.700) × 5.700 = −76.80`; `F_F = 10.400 − 10.263 =
0.137`; `F_N = 5.700 − 0.137 = 5.563`; `δ_N = (−76.80 − 0.137 × (−28.0))/
5.563`, strictly between −13.12 and −13.11. The 2025 input signature
`−76.80/5.700 = −13.47 ‰` agrees with the CSIRO modern intercept (O3) to
0.03 ‰. `dCN_present_inputs`, `dCN_present_value`, `dCI_present_vs_csiro`

**M12. Theorem 7: the fossil-fraction bound.** For every `δ_N` with
`b_K ≤ δ_N ≤ −8 ‰` (O8, M16; on Scripps the paper's admissible range
`−13.202 ‰ ≤ δ_N ≤ −8 ‰`, Figure 1): (a) Scripps window (O1), `f ≤ 0.2601`, and `|b_K + 13.202| ≤ 0.180`
gives `|f − 0.2601| ≤ 0.0090`; (b) every window with `b_K ≥ −14.444 ‰`
(O2), `f ≤ 0.3222 ± 0.0086`. In every case `f < 0.5`.
`f_bound_from_dCN_bound`, `f_P7_closed`, `f_scripps_P7`, `f_bound_scripps`,
`f_scripps_P7_sigma`, `f_window_P7_max`, `f_bound_windows`,
`f_window_P7_sigma`

**M13. Corollary 8: the non-fossil-fuel net flux is positive.**
`f ≤ 0.2601` and `F_net > 0` give `F_N = (1 − f) F_net ≥ 0.7399 F_net > 0`.
`FN_positive_corollary`. The sign of `F_N` is derived, not an input.
`F_N ≡ dN_N/dt` (Definition 1). `ΣF_other = F_net − E_fossil ≈ −4.7 GtC/yr`
and `ΣF_other ≠ F_N`; `f` uses `F_N` only (paper Section 2.4).

**M14. Theorem 9: `f` under Premise P8.** With `δ_N = −13 ‰` (O9) and
`δ_F = −28 ‰`, `f = (−13 − b_K)/15` and `σ_f = σ_b/15`. Scripps:
`f = 0.202/15 = 0.0135`, `|f − 0.202/15| ≤ 0.0120`. Every window with
`b_K ≥ −14.444 ‰`: `f ≤ 0.0963 ± 0.0115`. Every long window
(`b_K ≥ −13.739 ‰`): `f ≤ 0.05`. `f_under_constancy`,
`f_under_constancy_affine`, `f_scripps_P8`, `f_scripps_P8_sigma`,
`f_P8_max`, `f_P8_max_sigma`, `f_P8_long_windows`

**M15. `f` over the measured range of `δ_N`.** For every
`δ_N` from −13.063 ‰ (the long-window floor, from `f ≥ 0`, M6 and M16) to
−12.62 ‰ (the heaviest value of Proposition 6, −13.12 ± 0.5 ‰), the
Scripps intercept gives `0.0093 ≤ f ≤ 0.0379`. `f_worst_case_range`

**M16. The 1998-2025 sub-window.** `b_K = −12.789 ‰` (O10)
gives `f = −0.211/15 ≤ −0.014 < 0` under P8; since `b_K ≤ δ_N` whenever
`f ≥ 0` and `δ_F ≤ δ_N`, that window requires `δ_N ≥ −12.789 ‰`.
`f_post_break_negative`, `intercept_le_dCN`

**M17. Section 8.2: `b_K` selects `τ`.**
Inputs: `E_fossil = 10.400`, `F_net = 5.700` (O4); `b_K = −13.202`,
`σ = 0.180` (O1); `δ_F = −28` (O5); `δ_N = −13` (P8, O9: long-window
`b_K ∈ [−13.739, −13.063]`, no `τ`; M11: `δ_N = −13.12 ± 0.5`).
`predI(f, δ_N) = f (−28) + (1 − f) δ_N` (M8).

Case 1, `τ = τ_res = 3.8` (O6):
* `N_F = 39` (O4); `N_F/τ_res = 39/3.8 = 10.263`; `F_F = 10.400 − 10.263 = 0.137`;
  `f = 0.137/5.700 = 0.0240`. `tau_res_f_numeric`
* `predI(0.0240, −13) = −13.36`; `|−13.36 − (−13.202)| = 0.16 ≤ 0.180`.
  `tau_res_consistent`

Case 2, `τ = 60` (paper Section 8.2, the values of [14, 17, 36]):
* Eq. (21), `E_fossil(s) = α s`, `α = 10.4/175`, `T = 175`:
  `N_F = α τ (T − τ) + α τ² e^(−T/τ) ≈ 422`. `linear_ramp_inventory`
* `N_F/τ ≈ 7.0`; `F_F ≈ 10.4 − 7.0 = 3.4`; `f ≈ 3.4/5.7 ≈ 0.59`.
* (i) `δ_N = −13`: `f ≥ 0.59` ⇒ `−13.202 − predI(f, −13) ≥ 48 × 0.180 = 8.64`.
  `long_tau_inconsistent`
* (ii) `δ_N` from M10 at `f = 0.59`: `F_F = 3.363`, `F_N = 2.337`,
  `δ_N = (−76.80 + 3.363 × 28)/2.337 = +7.43`. `+7.43 > −8` contradicts O8
  (`δ_N ≤ −8`) and M11 (`δ_N = −13.12 ± 0.5`).
* (i) and (ii) both fail ⇒ `τ ≠ 60`.
* `τ = 50`: Eq. (21) gives `N_F = 375.9`, `F_F = 2.88`, `f = 0.506`;
  `−13.202 − predI(0.506, −13) = 7.38 = 41 × 0.180`.

Case 3, `f = 1` (paper Section 8.2, the Bern impulse response function [19]):
* `predI(1, δ_N) = −28 + 0 × δ_N = −28` for every `δ_N`.
* `−13.202 − (−28) = 14.798 ≥ 82 × 0.180 = 14.76`. `long_tau_inconsistent`

Measured `τ_res` (O6): `3.80 ± 0.12`, `3.83`, `3.70 ± 0.21`. `τ = 50` and
`τ = 60` are not measured values of `τ_res`.

## Part 4. Observations (OBSERVATION)

**O1. Scripps four-site intercept.** `b_K = −13.202 ± 0.180 ‰`, mean of
Point Barrow −13.200 ± 0.078, La Jolla −13.343 ± 0.100, Mauna Loa
−13.283 ± 0.067, South Pole −12.983 ± 0.057 (windows within 1977-2022,
`r²` 0.991-0.994); `0.180 = (−12.983 − (−13.343))/2`. Data: Keeling
et al. (2001) [22], calibration Lueker et al. (2020) [32]; replication in
Cohler and Soon (2026g) [11]; same result in Koutsoyiannis (2024a) [26],
Figure 10.

**O2. Every window intercept lies between −12.789 ‰ and −14.444 ‰.**
Data: Law Dome ice and firn and Cape Grim Air Archive, Francey et al.
(1999) [15]; Cape Grim CGO5011, Krummel et al. (2026) [29]; Cape Grim CO₂
[20]; Köhler et al. (2006) [24]; analysis in [11]. The paper's Tables 1
and 2, copied from the paper:

Table 1. Keeling intercepts (OLS; 1σ where reported; n.r. = not reported).

| Source and data | Window | N | b_K (‰) | r² |
|---|---|---|---|---|
| Koutsoyiannis (2024a) [26] Fig. 10, SIO four-site summary | 1977–2022 | n.r. | −13.2 ± 0.2 | n.r. |
| SIO replication, four-site mean | 1978–2022 | 169 | −13.202 ± 0.180 | 0.991–0.994 |
| Köhler et al. (2006) [24], Law Dome ice and firn | 1006–1993 | n.r. | −13.1 | 0.96 |
| Replication on Francey et al. (1999) [15] Tables 2–3 | 1006–1993 | 72 | −13.063 ± 0.154 | 0.959 |
| Same, with CGAA flasks to 1996 | 1006–1996 | 90 | −13.226 ± 0.103 | 0.976 |
| Koutsoyiannis (2024a) [26] Fig. 14, Böhm et al. (2002) [2] atmospheric series | 1520–1997 | n.r. | −13.3 | n.r. |
| Full CSIRO record | 1006–2025 | 101 | −13.445 ± 0.071 | 0.9873 |
| CSIRO, from 1750 | 1750–2025 | 89 | −13.591 ± 0.075 | 0.9876 |
| CSIRO, from 1850 | 1850–2025 | 83 | −13.739 ± 0.071 | 0.9898 |
| CSIRO modern | 1971–2025 | 47 | −13.444 ± 0.066 | 0.9934 |
| Cape Grim | 1978–2025 | 43 | −13.310 ± 0.068 | 0.9930 |
| Cape Grim, pre-break | 1978–1998 | 16 | −14.444 ± 0.172 | 0.9910 |
| Cape Grim, post-break | 1998–2025 | 28 | −12.789 ± 0.049 | 0.9969 |

Table 2. Upper bounds on `f` by window, `δ_F = −28 ‰`. `f_P7`: `δ_N = −8 ‰`,
`σ_f = σ_b/20`. `f_P8`: `δ_N = −13 ‰`, `σ_f = σ_b/15`.

| Window | Span | b_K (‰) | f_P7 | f_P8 |
|---|---|---|---|---|
| SIO four-site summary | 1977–2022 | −13.2 ± 0.2 | 0.260 ± 0.010 | 0.013 ± 0.013 |
| Law Dome replication | 1006–1993 | −13.063 ± 0.154 | 0.253 ± 0.008 | 0.004 ± 0.010 |
| Law Dome with CGAA | 1006–1996 | −13.226 ± 0.103 | 0.261 ± 0.005 | 0.015 ± 0.007 |
| Full CSIRO record | 1006–2025 | −13.445 ± 0.071 | 0.272 ± 0.004 | 0.030 ± 0.005 |
| CSIRO, from 1750 | 1750–2025 | −13.591 ± 0.075 | 0.280 ± 0.004 | 0.039 ± 0.005 |
| CSIRO, from 1850 | 1850–2025 | −13.739 ± 0.071 | 0.287 ± 0.004 | 0.049 ± 0.005 |
| CSIRO modern | 1971–2025 | −13.444 ± 0.066 | 0.272 ± 0.003 | 0.030 ± 0.004 |
| Cape Grim | 1978–2025 | −13.310 ± 0.068 | 0.266 ± 0.003 | 0.021 ± 0.005 |
| Cape Grim, pre-break | 1978–1998 | −14.444 ± 0.172 | 0.322 ± 0.009 | 0.096 ± 0.011 |
| Cape Grim, post-break | 1998–2025 | −12.789 ± 0.049 | 0.239 ± 0.002 | −0.014 ± 0.003 |
| SIO replication mean | 1978–2022 | −13.202 ± 0.180 | 0.260 ± 0.009 | 0.013 ± 0.012 |

**O3. CSIRO modern intercept, 1971-2025.** `b_K = −13.444 ± 0.066 ‰`
(N = 47, `r²` = 0.9934). [11, 15, 20, 29]

**O4. 2025 values.** `C = 907` and `F_net = 5.700` [30];
`δ_atm = −8.700` and `dδ_atm/dt = −0.0300 ± 0.003 ‰/yr` [29, 11];
`E_fossil = 10.400` [16].
`N_F(2025) = ∫ E_fossil(s) exp(−(2025 − s)/τ_res) ds = 39` (paper Eq. 21,
the [16] emission series, `τ_res = 3.8`).

**O5. `δ_F ≈ −28 ‰`** for the present fuel mix (Andres et al. 2000 [1];
paper Section 2.5). Paper Section 4.4: `δ_F ∈ [−32, −24]` ⇒ Scripps
`f ∈ [0.22, 0.33]`; `f > 0.5` ⇒ `δ_F > −18.4`.

**O6. Premise P4, `τ_res ≈ 3.8 yr`.**
* `τ_res = 3.80 ± 0.12` by Refined Reservoir Routing on Mauna Loa and
  Barrow (Koutsoyiannis 2024b [27]).
* `τ_res = M_a/F_out = 3.83` from the gross fluxes of IPCC AR6 Figure 5.12
  [3] (paper's computation); `3.70 ± 0.21` over AR3-AR6 [8].
* `τ_rel = 18.383 ± 0.015` (bomb ¹⁴C) `≠ τ_res`; `τ_rel` is not used for
  `τ_res` anywhere in the paper.

**O7. Premise P5.** `F_net > 0` on every window: Mauna Loa since 1958
[30], Law Dome industrial era [15]. `dδ_atm/dt < 0` over the industrial era
[15, 23, 11]. `E_fossil`: < 0.01 (1850) → 10.4 (2025) [16]. Paper Premise
P5 on the 2009 and 2020 dips: "negligible when integrated over any window
longer than τ_res ≈ 3.8 yr."

**O8. Premise P7, source signatures.**
* Ocean outgassing ≈ −8 (surface-ocean DIC +1.5 [28, 35]; gas-DIC
  fractionation ≈ −9 [34, 38]); plant and soil respiration ≈ −25 [25];
  C3 biomass burning ≈ −27; volcanic ≈ −5 [13]; carbonate weathering ≈ 0.
* Ocean outgassing is the heaviest major source ⇒ `δ_N ≤ −8`.
* M11: `δ_N = −13.12 ± 0.5 ≤ −8`.
* M10 inputs: `d(C δ_atm)/dt`, `F_F`, `δ_F`, `F_N`. Gross non-fossil-fuel
  fluxes ∉ inputs. Paper Premise P7: "removal fractionation enriches each
  origin pool and depletes its outflow by the same amount, so the two
  cancel in the net."

**O9. Premise P8, `δ_N ≈ −13 ‰`.**
* Long-window intercepts, every window starting between 1006 and 1850:
  `b_K ∈ [−13.739, −13.063]` [11, 15, 24]. No `τ` enters.
* `f ≥ 0` (M6) and `δ_F < δ_N` ⇒ `b_K ≤ δ_N` (`intercept_le_dCN`) ⇒
  `δ_N ≥ −13.063`; M11:
  `δ_N = −13.12 ± 0.5`. Paper Premise P8: "The value δ13CN = −13‰ used in
  Theorem 9 is the measured value".
* Böhm et al. (2002) [2] sclerosponge: ±0.07 before 1850.
* Used in M14 (paper Section 7) and in M17 Case 1 and Case 2 (i)
  (paper Section 8.2).

**O10. The 1998 break.** 1978-1998: `b_K = −14.444 ± 0.172 ‰`
(`r²` = 0.9910); 1998-2025: `b_K = −12.789 ± 0.049 ‰` (`r²` = 0.9969);
`Δb_K = +1.655`, `t_HAC` = 14.51, `p < 10⁻⁴` [11, 20, 29].
`Δb_K > 0`: toward −8, away from `δ_F = −28`.

## Conclusion

**What the paper proves.**
* `f ≤ 0.2601 ± 0.0090` on Scripps for every `δ_N ∈ [−13.202, −8]` (M12).
* `f = 0.0135 ± 0.0120` under P8 (M14).
* `0.0093 ≤ f ≤ 0.0379` over `δ_N ∈ [−13.063, −12.62]` (M15).
* `f = 0.024` from `τ_res` with no `δ` input (M17 Case 1).
* `max f = 0.3222 + 0.0086 < 0.5 < 0.8 < 1` on every window (M12).
* `F_N > 0` (M13).
* `τ ≠ 60` (48σ) and `f ≠ 1` (82σ) (M17).

**The claim under test.** Paper Section 4.4: "If f ≈ 1, as the IPCC,
NASA, NOAA, and Engelbeen et al. (2024) [14] hold, then δ13CI ≈ δ13CF ≈
−28‰." Engelbeen, Hannon and Burton (2024), p. 4: "nearly all
the increase in atmospheric CO2 is from human emissions, most of which are
from fossil fuel use"; p. 7: "The carbon mass balance is what definitely
proves that humans are the main cause of the increase of CO2 in the
atmosphere."

**Source means origin.** `ΔC = ∫F_net dt = ∫F_F dt + ∫F_N dt` (M5, D2,
D3); fossil share `= f`. `F_net` at `E_fossil = 0` has no measurement.
`F_net = E_fossil + ΣF_other` holds for every value of `ΣF_other`
(paper Sections 2.4, 9.2).

**What it rests on.** D1-D6, O1-O10, M1-M17. No other premise. No model
output.

## Provenance of every premise

| Premise | Kind | Source | Item |
|---|---|---|---|
| δ definition | Classical | Craig 1957; Keeling 1958; Werner and Brand 2001 | D1 |
| Origin pools | Classical | Lavoisier 1789; Dalton 1808 | D2, M5 |
| P1 each isotope conserved | Classical | Lavoisier 1789; Dalton 1808; NUBASE2020; AME2020 | D3 |
| P2 small ratio | Measured | Werner and Brand 2001; IUPAC CIAAW 2024 | D4 |
| P3 removal by identity | Classical | Dalton 1808 | D5 |
| P4 `τ_res ≈ 3.8 yr` | Measured | [27], [3], [8] | O6 |
| P5 trends, monotone emissions | Measured | [30], [15], [16], [23] | O7, M6 |
| P6 Keeling intercept | Classical and proved | Keeling 1958; [26] Eq. 7 | D6, M7 |
| P7 `δ_N ≤ −8 ‰` | Measured | [13, 25, 28, 34, 35, 38] | O8 |
| P8 `δ_N ≈ −13 ‰` | Measured | [11, 15, 24], [2] | O9 |
| Intercepts | Measured | [11, 15, 20, 22, 24, 26, 29, 32] | O1-O3, O10 |
| 2025 values, `δ_F` | Measured | [16, 29, 30], [1] | O4, O5 |
