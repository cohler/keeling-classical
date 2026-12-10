import Keeling

set_option linter.style.header false

/-!
# Premise P3: removal by chemical identity

Source: Dalton (1808), *A New System of Chemical Philosophy*, Part I,
Chapter II, "On the Constitution of Bodies", page 143: "Therefore we may
conclude that the ultimate particles of all homogeneous bodies are
perfectly alike in weight, figure, &c."

A CO₂ molecule carries no record of where its carbon came from. Two
molecules of the same species (¹²CO₂, or ¹³CO₂) are alike, whatever their
origin. So any removal process (air–sea gas exchange, photosynthetic
uptake, mineral weathering) removes each molecule of a given species at
the same rate, whether its carbon came from fossil-fuel combustion or
from a non-fossil-fuel source.

The paper's Premise P3 (page 6) states exactly this, and uses it in two
places: the removal term `N_F / τ_res` of Eq. (3), and the cancellation
of removal fractionation in the per-origin balance of §4.4.

This file proves:

* `removal_total`, `removal_share`: if every molecule is removed at the
  same rate `k`, the fossil-origin pool loses `k N_F`, the
  non-fossil-fuel pool loses `k N_N`, the total loses `k C`, and each
  pool's share of the removal equals its share of the atmosphere.
* `removal_rate_tau`: with `k = 1/τ_res`, the fossil-origin pool loses
  `N_F / τ_res`, the removal term of the paper's Eq. (3).
* `fractionation_same_for_both_pools`: a removal process that favors one
  isotope applies one factor `α` to ¹³CO₂ relative to ¹²CO₂. For any pool
  with ratio `R`, its ¹³C/¹²C removal ratio is `α R`, the same function of
  `R` for both pools.
* `fractionation_conserves_13C`: removal only divides a pool's ¹³C
  between what stays and what leaves; the two parts always sum to the
  ¹³C the pool had. Fractionation changes the division, never the total.

No new postulate enters: P3 is Dalton's statement that particles of a homogeneous body are alike,
applied to CO₂ molecules.
-/

namespace KeelingClassical.Removal

/-- Removing every molecule at rate `k` removes `k N_F + k N_N = k C`. -/
theorem removal_total (k NF NN : ℝ) : k * NF + k * NN = k * (NF + NN) := by
  ring

/-- Each pool's share of the removal equals its share of the atmosphere. -/
theorem removal_share {k NF NN : ℝ} (hk : k ≠ 0) (hC : NF + NN ≠ 0) :
    k * NF / (k * (NF + NN)) = NF / (NF + NN) := by
  fsr

/-- With `k = 1/τ_res`, the fossil-origin pool loses `N_F / τ_res`
(the removal term of the paper's Eq. (3)). -/
theorem removal_rate_tau (τ NF : ℝ) : (1 / τ) * NF = NF / τ := by
  ring

/-- A removal process with ¹³C/¹²C factor `α` removes ¹³C and ¹²C from a
pool with ratio `R` in the ratio `α R`, whichever pool it is. -/
theorem fractionation_same_for_both_pools {α k R N12 : ℝ} (hk : k ≠ 0) (hN : N12 ≠ 0) :
    (α * k * (R * N12)) / (k * N12) = α * R := by
  fsr

/-- Removal divides a pool's ¹³C between what stays and what leaves; the
two always sum to the pool's ¹³C. -/
theorem fractionation_conserves_13C (N13 r13 : ℝ) : (N13 - r13) + r13 = N13 := by
  ring

end KeelingClassical.Removal
