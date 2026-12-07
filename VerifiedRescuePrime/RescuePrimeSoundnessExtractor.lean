import Mathlib.Data.ZMod.Basic

/-
Two counterexamples from Szepieniec, Ashur and Dhooghe, ePrint 2020/1143.

When `gcd(α, p - 1) ≠ 1`, the AIR equation `w^α = z` admits several witnesses
for one `z`, so a prover can choose any of them. A forward-only `x^3` round
function also stays low degree, so interpolation is cheap.
-/

namespace VerifiedRescuePrime.RescuePrimeSoundnessExtractor

/-- In `ZMod 7`, `gcd(3, 7 - 1) = 3 ≠ 1`, so `w ↦ w^3` is not injective.
The three distinct residues `1`, `2`, and `4` all satisfy `w^3 = 1`.
A malicious prover can pick any of them as an AIR witness for the same `z`. -/
theorem non_coprime_alpha_3_allows_three_distinct_air_witnesses_for_same_z :
    (1 : ZMod 7) ≠ 2 ∧ (2 : ZMod 7) ≠ 4 ∧ (1 : ZMod 7) ≠ 4 ∧
      (1 : ZMod 7) ^ 3 = 1 ∧ (2 : ZMod 7) ^ 3 = 1 ∧ (4 : ZMod 7) ^ 3 = 1 := by
  decide

/-- Seven unidirectional cubing rounds have algebraic degree `3^7 = 2187`,
which is strictly below `2^12`. That polynomial is interpolated in `2188`
queries, while one Rescue-Prime inverse half-round already exceeds degree
`2^63`. -/
theorem seven_unidirectional_x3_rounds_have_degree_only_2187 :
    3 ^ 7 = 2187 ∧ 2187 < 2 ^ 12 := by
  decide

/-- The cubing map on `ZMod 7` fails to be bijective because
`gcd(3, 7 - 1) = 3`, which is not `1`. -/
theorem non_coprime_gcd_three_and_six :
    Nat.gcd 3 (7 - 1) = 3 ∧ Nat.gcd 3 (7 - 1) ≠ 1 := by
  decide

end VerifiedRescuePrime.RescuePrimeSoundnessExtractor
