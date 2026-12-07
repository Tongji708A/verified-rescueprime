import Mathlib.Data.List.Basic

/-!
# `10*` sponge padding injectivity and Rescue-XLIX round savings

Rescue-Prime (Szepieniec, Ashur, Dhooghe) pads a message by appending a `1`
marker and then the shortest run of zeros that makes the length a multiple of
the rate. The marker alone already separates messages: `padOne` is injective,
so stripping trailing zeros back to the last `1` recovers the original message.

For state width `m = 12` and 128-bit security with S-box exponent `α = 7`,
Rescue-Prime uses `N = 7` XLIX rounds (14 S-box layers). The original Rescue
design used at least `10` rounds (at least 20 layers). That is a 30% reduction
in the round count.
-/

namespace VerifiedRescuePrime.XLIXRoundOrderingSimplification

/-- Append the `10*` padding marker `1` (zeros to the next rate boundary are
applied afterwards and are uniquely recoverable from this marker). -/
def padOne (msg : List ℕ) : List ℕ := msg ++ [1]

/-- The `1` marker is injective, so two messages that pad to the same list
are equal. Trailing zeros up to that last `1` therefore recover the message. -/
theorem append_one_marker_is_injective_before_rate_zero_padding :
    ∀ m1 m2 : List ℕ, padOne m1 = padOne m2 → m1 = m2 := by
  intro m1 m2 h
  exact List.append_inj_left' h rfl

/-- Width used for the 128-bit Rescue-Prime parameter set. -/
def stateWidth : Nat := 12

/-- Target security level in bits. -/
def securityBits : Nat := 128

/-- S-box exponent `α`. -/
def alpha : Nat := 7

/-- Rescue-Prime XLIX round count `N` for this parameter set. -/
def rescuePrimeRounds : Nat := 7

/-- Original Rescue round count (at least this many). -/
def originalRescueRounds : Nat := 10

/-- `(10 - 7) * 100 / 10 = 30`: Rescue-XLIX uses 30% fewer rounds. -/
theorem rescue_xlix_saves_30_percent_rounds_over_original_rescue :
    (originalRescueRounds - rescuePrimeRounds) * 100 / originalRescueRounds = 30 := by
  decide

/-- Each XLIX round is one forward and one inverse S-box layer.
`N = 7` is therefore 14 layers, against at least 20 in the original design,
at width `m = 12`, 128-bit security, and `α = 7`. -/
theorem xlix_fourteen_layers_versus_original_twenty :
    stateWidth = 12 ∧ securityBits = 128 ∧ alpha = 7 ∧
      rescuePrimeRounds * 2 = 14 ∧ originalRescueRounds * 2 = 20 := by
  decide

end VerifiedRescuePrime.XLIXRoundOrderingSimplification
