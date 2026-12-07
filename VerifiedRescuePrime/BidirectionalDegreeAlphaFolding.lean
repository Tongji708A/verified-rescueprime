/-
Degree-alpha inverse-power AIR witness uniqueness for Rescue-Prime
(Szepieniec, Ashur and Dhooghe, ePrint 2020/1143).

The STARK AIR verifier checks only the low-degree equation `powAlpha w = z`.
When the power map and its inverse are mutual two-sided inverses, that check
is equivalent to the witness identity `w = invPowAlpha z`.
-/

namespace VerifiedRescuePrime.BidirectionalDegreeAlphaFolding

universe u

/-- A two-sided inverse pair means the degree-alpha constraint
`powAlpha w = z` is equivalent to `w = invPowAlpha z`. -/
theorem bijective_power_map_uniquely_characterizes_inverse_via_degree_alpha_check
    {F : Type u} (powAlpha invPowAlpha : F → F)
    (hLeft : ∀ w, invPowAlpha (powAlpha w) = w)
    (hRight : ∀ z, powAlpha (invPowAlpha z) = z) :
    ∀ w z : F, powAlpha w = z ↔ w = invPowAlpha z := by
  intro w z
  constructor
  · intro h
    rw [← h, hLeft]
  · intro h
    rw [h, hRight]

/-- Goldilocks prime `p = 2^64 - 2^32 + 1`. -/
def goldilocksPrime : Nat := 2 ^ 64 - 2 ^ 32 + 1

/-- Rescue-Prime forward S-box exponent alpha = 7 (AIR degree 7). -/
def forwardExponent : Nat := 7

/-- Modular inverse exponent `alpha⁻¹ mod (p - 1)`, the unique residue in
`1 .. p - 2`. It is the four-cycle representative
`(4 * (p - 1) + 1) / 7`, since `7 * 4 = 28 ≡ 1 (mod 27)` is not the relation
used here: directly, `7` divides `4 * (p - 1) + 1` and the product is
`1` modulo `p - 1`. -/
def inverseExponent : Nat := (4 * (goldilocksPrime - 1) + 1) / 7

/-- `p - 1 = 2^64 - 2^32`, the exponent modulus of the multiplicative group. -/
theorem goldilocks_exponent_modulus :
    goldilocksPrime - 1 = 2 ^ 64 - 2 ^ 32 ∧
      goldilocksPrime = 2 ^ 64 - 2 ^ 32 + 1 := by
  decide

/-- Forward degree 7 versus inverse exponent `10540996611094048183 > 2^63`.
`(7 * invExp) % (p - 1) = 1`, and the degree ratio is above `10^18`. -/
theorem goldilocks_x7_vs_inverse_exponent_degree_gap :
    forwardExponent = 7 ∧
      inverseExponent = 10540996611094048183 ∧
        inverseExponent = (4 * (2 ^ 64 - 2 ^ 32) + 1) / 7 ∧
          (7 * 10540996611094048183) % (2 ^ 64 - 2 ^ 32) = 1 ∧
            10540996611094048183 > 2 ^ 63 ∧
              10540996611094048183 / 7 > 10 ^ 18 := by
  decide

end VerifiedRescuePrime.BidirectionalDegreeAlphaFolding
