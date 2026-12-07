import Mathlib.Tactic.NormNum

/-!
# `2s`-bit sponge capacity sizing for Rescue-Prime

Rescue-Prime (Szepieniec–Ashur–Dhooghe) instantiates the sponge over the
Goldilocks prime field. A capacity of `c` field elements has `goldilocksP ^ c`
possible internal states, so the birthday collision bound is about half the
bit length of that cardinality.

Four capacity elements clear the `2 ^ 255` threshold (more than 127.5 bits of
collision security). Two capacity elements stay strictly below `2 ^ 128`, so
the birthday root is under `2 ^ 64` and does not meet a 128-bit collision
target.
-/

namespace VerifiedRescuePrime.SpongeCapacityCollisionSecurity

/-- The Goldilocks prime `p = 2^64 - 2^32 + 1`. -/
def goldilocksP : ℕ := 2 ^ 64 - 2 ^ 32 + 1

/-- Four Goldilocks capacity elements exceed the `2^255` collision threshold,
giving more than 127.5 bits of sponge birthday security. -/
theorem four_goldilocks_capacity_elements_exceed_256_bit_collision_threshold :
    goldilocksP ^ 4 > 2 ^ 255 := by
  decide

/-- Two Goldilocks capacity elements stay below `2^128`, so the birthday root
is under `2^64` and the construction does not reach 128-bit collision
resistance. -/
theorem two_goldilocks_capacity_elements_cap_collision_security_at_64_bits :
    goldilocksP ^ 2 < 2 ^ 128 := by
  decide

/-- Four Goldilocks capacity elements still sit strictly under a full
`2^256` state space, since `goldilocksP < 2^64`. -/
theorem four_goldilocks_capacity_elements_below_full_256_bit_state_space :
    goldilocksP ^ 4 < 2 ^ 256 := by
  decide

end VerifiedRescuePrime.SpongeCapacityCollisionSecurity
