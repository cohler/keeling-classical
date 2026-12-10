import KeelingClassical.Keeling1958
import KeelingClassical.Craig1957
import KeelingClassical.CarbonStability
import KeelingClassical.SmallRatio
import KeelingClassical.RemovalByIdentity
import KeelingClassical.Audit

/-!
# Keeling Classical Equivalences

Companion to the paper by Cohler and Soon, *A Lean-Verified Isotopic
Falsification of Fossil Dominance in Atmospheric CO₂ via Origin-Based
Mass Partitioning and the Keeling Intercept* (`paper/keeling-lean.pdf`).

The paper and its `keeling-lean` formalization are unchanged. This
library imports `keeling-lean`, pinned to commit `fd8f51d`, and proves
that its definitions and premises follow from classical sources:

  * Lavoisier (1789), conservation of mass
  * Dalton (1808), chemistry neither creates nor destroys atoms, and
    the particles of a homogeneous body are perfectly alike
  * NUBASE2020 and AME2020, ¹²C and ¹³C are stable nuclei
  * Craig (1957), definition of δ
  * Werner and Brand (2001) and IUPAC CIAAW (2024), the ¹³C/¹²C ratio of
    the VPDB standard
  * Keeling (1958), the intercept of δ against 1/concentration
-/
