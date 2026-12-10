import Keeling
import KeelingClassical.Keeling1958
import KeelingClassical.Craig1957
import KeelingClassical.CarbonStability
import KeelingClassical.SmallRatio
import KeelingClassical.RemovalByIdentity

set_option linter.style.header false

/-!
# Axiom audit

Prints the axioms used by every theorem of the `keeling-lean`
formalization and of this companion library. The GitHub build fails
if any of them uses `sorry` or any axiom other than `propext`,
`Classical.choice`, `Quot.sound`.
-/

-- keeling-lean (commit fd8f51d, tag v1.3)
#print axioms Keeling.mass_cons_per_isotope
#print axioms Keeling.small_ratio_expansion
#print axioms Keeling.mul_dlin
#print axioms Keeling.isotope_balance
#print axioms Keeling.dCI_from_decomposition
#print axioms Keeling.origin_partition
#print axioms Keeling.integral_exp_kernel
#print axioms Keeling.kernel_bound_of_monotone
#print axioms Keeling.FF_nonneg_of_kernel_bound
#print axioms Keeling.f_nonneg_window
#print axioms Keeling.keeling_mass_weighted_mean
#print axioms Keeling.mass_partition_eq
#print axioms Keeling.f_monotone_in_dCN
#print axioms Keeling.intercept_le_dCN
#print axioms Keeling.dCN_direct
#print axioms Keeling.dCN_present_inputs
#print axioms Keeling.dCN_present_value
#print axioms Keeling.dCI_present_vs_csiro
#print axioms Keeling.f_bound_from_dCN_bound
#print axioms Keeling.f_P7_closed
#print axioms Keeling.f_scripps_P7
#print axioms Keeling.f_bound_scripps
#print axioms Keeling.f_scripps_P7_sigma
#print axioms Keeling.f_window_P7_max
#print axioms Keeling.f_bound_windows
#print axioms Keeling.f_window_P7_sigma
#print axioms Keeling.FN_positive_corollary
#print axioms Keeling.f_under_constancy
#print axioms Keeling.f_under_constancy_affine
#print axioms Keeling.f_scripps_P8
#print axioms Keeling.f_scripps_P8_sigma
#print axioms Keeling.f_P8_max
#print axioms Keeling.f_P8_max_sigma
#print axioms Keeling.f_P8_long_windows
#print axioms Keeling.f_worst_case_range
#print axioms Keeling.f_post_break_negative
#print axioms Keeling.tau_res_f_numeric
#print axioms Keeling.tau_res_consistent
#print axioms Keeling.long_tau_inconsistent
#print axioms Keeling.linear_ramp_inventory

-- keeling-classical: Keeling (1958)
#print axioms KeelingClassical.massWeightedMean_const
#print axioms KeelingClassical.keeling1958_line

-- keeling-classical: Craig (1957)
#print axioms KeelingClassical.dlin_eq_craigDelta
#print axioms KeelingClassical.craig_ratio_vs_total

-- keeling-classical: carbon isotope stability (Lavoisier, Dalton, NUBASE2020, AME2020)
#print axioms KeelingClassical.CarbonStability.carbon_isotopes_stable

-- keeling-classical: Premise P2, small ratio (IUPAC CIAAW 2024)
#print axioms KeelingClassical.R_of_craigDelta
#print axioms KeelingClassical.ratio_small

-- keeling-classical: Premise P3, removal by chemical identity (Dalton 1808)
#print axioms KeelingClassical.Removal.removal_total
#print axioms KeelingClassical.Removal.removal_share
#print axioms KeelingClassical.Removal.removal_rate_tau
#print axioms KeelingClassical.Removal.fractionation_same_for_both_pools
#print axioms KeelingClassical.Removal.fractionation_conserves_13C
