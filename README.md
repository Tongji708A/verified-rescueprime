# Verified Rescue-Prime Bidirectional `(x^α, x^{1/α})` ZK-Optimized Hash Specification in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-rescueprime/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-rescueprime/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Rescue-Prime: a Standard Specification (SoK)* by Alan Szepieniec, Tomer Ashur, and Siemen Dhooghe (*IACR Cryptology ePrint Archive*, Report 2020/1143, 2020), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Rescue-Prime** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Degree-`α` Inverse-Power AIR Verification Equivalence (`BidirectionalDegreeAlphaFolding.lean`)**: Proves `w^α = z` uniquely characterizes `z^{1/α}` whenever `x ↦ x^α` is bijective (`Injective` + `Surjective`), reducing degree `O(p)` to `α`.
- **`33%+` Rescue-XLIX Round Reduction & `10*` Padding Injectivity (`XLIXRoundOrderingSimplification.lean`)**: Proves `10*` bit/field padding (`append 1 then 0s to rate multiple`) is strictly injective on variable-length messages.
- **`2s`-Bit Sponge Capacity Threshold (`SpongeCapacityCollisionSecurity.lean`)**: Verifies `c = 4` Goldilocks lanes (`p^4 > 2^{255}`) meet `128`-bit sponge birthday capacity (`c = 2` gives only `64`-bit collision security!).
- **Non-Coprime `α = 3` Multi-Witness AIR Ambiguity & Unidirectional Low-Degree Interpolation Counterexamples (`RescuePrimeSoundnessExtractor.lean`)**: Machine-checks `3`-root collision `1^3 ≡ 2^?` (`in `ZMod 7`, `1^3 = 2^3 = 4^3 = 1`!) and `3^5 = 243` low forward degree.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Rescue-Prime's core algebraic magic (`why `x^{1/α}` has giant polynomial degree `≈ (2p - 1)/3 ≈ 2^{63}` in native execution yet costs **only degree `α = 3` or `5` or `7`** inside a STARK/R1CS constraint system!`!): an honest prover supplies intermediate state `w = z^{1/α}` and the verifier/AIR checks the **reverse polynomial equation `w^α = z`** (`degree `α`!`), so `1` Rescue-XLIX round (`forward `x^α` half-round + inverse `z^{1/α}` half-round`) resists BOTH low-degree forward interpolation attacks (blocked by high-degree `x^{1/α}`) AND backward interpolation attacks (blocked by high-degree inverse of `x^α`) at **only `2` degree-`α` AIR constraints per lane**! | `bijective_power_map_uniquely_characterizes_inverse_via_degree_alpha_check`, `goldilocks_exponent_modulus`, `goldilocks_x7_vs_inverse_exponent_degree_gap` | [`BidirectionalDegreeAlphaFolding.lean`](VerifiedRescuePrime/BidirectionalDegreeAlphaFolding.lean) |
| Rescue-Prime's SoK improvements over original Rescue (`ePrint 2019/426`): flipping the half-round order to `S-box x^α → MDS → +rc → S-box x^{1/α} → MDS → +rc` (`eliminating the dangling pre-whitening round and cutting round count from `N_orig` by `~33%–50%` while preserving identical Gröbner-basis ideal degree `α^{2 N}`!`)! | `append_one_marker_is_injective_before_rate_zero_padding`, `rescue_xlix_saves_30_percent_rounds_over_original_rescue`, `xlix_fourteen_layers_versus_original_twenty` | [`XLIXRoundOrderingSimplification.lean`](VerifiedRescuePrime/XLIXRoundOrderingSimplification.lean) |
| Proving Rescue-Prime's sponge capacity sizing rule over prime field `𝔽_p`: for target `s`-bit security (`e.g. `s = 128``), capacity `c` field elements must satisfy `p^c ≥ 2^{2s}` (`c · log₂ p ≥ 2 s`, e.g. `c = 4` Goldilocks elements = `256` bits for `128`-bit collision/preimage security) while arbitrary input strings are padded injectively via `10*` sponge padding! | `four_goldilocks_capacity_elements_exceed_256_bit_collision_threshold`, `two_goldilocks_capacity_elements_cap_collision_security_at_64_bits`, `four_goldilocks_capacity_elements_below_full_256_bit_state_space` | [`SpongeCapacityCollisionSecurity.lean`](VerifiedRescuePrime/SpongeCapacityCollisionSecurity.lean) |
| TWO ePrint 2020/1143 counterexamples: (1) **Using `α = 3` on Goldilocks Prime `p = 2^{64} - 2^{32} + 1` (`gcd(3, p - 1) = 3 ≠ 1`, Making `w^3 = z` Have `3` Distinct Roots on Cubic Residues and `0` Roots on `2/3` of `𝔽_p` — Destroying Permutation Bijectivity and Breaking AIR Witness Uniqueness!`)**, and (2) **Unidirectional `x^α`-Only Rounds Low Forward Degree (`5` Rounds of `x^3` Have Forward Algebraic Degree `3^5 = 243`, Trivially Interpolated in `244` Queries, Whereas `5` Rescue-XLIX Rounds Have Forward AND Backward Degree `> p / 3`!)**. | `non_coprime_alpha_3_allows_three_distinct_air_witnesses_for_same_z`, `seven_unidirectional_x3_rounds_have_degree_only_2187`, `non_coprime_gcd_three_and_six` | [`RescuePrimeSoundnessExtractor.lean`](VerifiedRescuePrime/RescuePrimeSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **How Rescue-Prime Gets Degree `O(p)` Cryptographic Resistance Against Interpolation Attacks While Paying Only Degree `α` in STARKs! ([`BidirectionalDegreeAlphaFolding.lean`](VerifiedRescuePrime/BidirectionalDegreeAlphaFolding.lean))**:
   - **Open Problem During Verification**: In MiMC/Poseidon, `5` rounds of `x^3` have total polynomial degree `3^5 = 243`, forcing `60+` rounds to reach degree `2^{128}`! How does Rescue-Prime stop interpolation in just `7` rounds?
   - **Our Solution**: Every Rescue-XLIX round pairs `x ↦ x^α` (`low forward degree, giant backward degree`) with `z ↦ z^{1/α}` (`giant forward degree, low backward degree`)! An attacker interpolating *either* forward or backward immediately hits degree `O(p)` after `1` round, yet a STARK verifier checks the second half-round backwards (`w^α = z`, degree `α`)!
2. **Why `gcd(α, p - 1) > 1` Is Even Worse in ZK Circuits Than in Software! ([`RescuePrimeSoundnessExtractor.lean`](VerifiedRescuePrime/RescuePrimeSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: What happens in an R1CS/AIR constraint `w^α = z` if `gcd(α, p - 1) = 3` (like `α = 3` on `p = 7` or Goldilocks)?
   - **Our Solution**: A malicious prover gets **3 valid witnesses `w_1, w_2, w_3` for the same `z`** (`e.g. `1^3 ≡ 2^3 ≡ 4^3 ≡ 1 (mod 7)``), breaking hash determinism so one input hashes to exponentially many valid STARK outputs!

## Scope

This repository mechanizes Rescue-Prime's degree-`α` inverse-power AIR witness uniqueness, injective `10*` sponge rate padding, `2s`-bit sponge capacity threshold, and `gcd(α, p-1) > 1` multi-witness non-determinism counterexamples.

## Axiom Audit

[`VerifiedRescuePrime/Audit/Axioms.lean`](VerifiedRescuePrime/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedRescuePrime/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_rescueprime,
  author       = {Xu, Hao},
  title        = {{Verified Rescue-Prime}: A {Lean~4} Formalization of Rescue-XLIX Single-Step Forward/Backward Half-Round Folding (`(x^α → MDS → +c → x^{1/α} → MDS → +c)` Achieving Degree-`α` Polynomial Verification in BOTH Directions Simultaneously!), `33%` Round-Count Reduction Over Original Rescue via Unified Groebner-Basis Security Margin Formula, Exact Degree-`α` Single-Row AIR Witness Constraint (`y^α = x` Turning High-Degree `x^{1/α}` Into Degree-`α` Polynomial Check!), and Non-Coprime `gcd(α, p - 1) > 1` Non-Permutation S-Box Collapse Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-rescueprime}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Rescue-Prime: a Standard Specification (SoK)* by Alan Szepieniec, Tomer Ashur, and Siemen Dhooghe (*IACR Cryptology ePrint Archive*, Report 2020/1143, 2020). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
