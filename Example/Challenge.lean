import Review.formal.ProblemStatement

/-!
# Challenge: one agreed statement, proved by a development the verifier never sees

Public. The verifier builds this file; the prover's proof must state exactly this
theorem. The proposition is `EllipticLogarithm.statement`, declared in the single
module `Review.formal.ProblemStatement`, which imports only Mathlib.

`EllipticLogarithm.statement` says a fixed deterministic Turing machine solves the
discrete logarithm, and the order of the base point, on every elliptic curve over
every finite field within `2 ^ (C * sqrt (b * log b))` steps and `(b+1)^D` cells of
tape, for fixed `C` and `D`, with `b` the bit length of the field cardinality; the
same two bounds hold with `b` replaced by the encoded input length. It is a bound on
every input, not an asymptotic one, and neither constant is pinned to any value. The
input encoding it quantifies over lives in the public environment, so it is trusted,
not re-checked.

`public-modules.txt` lists what is published alongside this one: Mathlib, and no
module of the development. The verifier builds this module and its imports to
compute the public-environment root. Of the development's 880 modules, only this
statement module reaches the verifier; the other 879 -- the encoding, the machine,
and the complexity argument -- stay with the prover and are kernel-checked inside
the guest.

This file takes no position on whether the theorem holds.
-/

theorem elliptic_logarithm_search : EllipticLogarithm.statement := sorry
