# Reproducing the pico-lean measurement

These files let anyone re-run the measurements this fork was made for. They are
inputs to [pico-lean](https://github.com/brevis-network/pico-lean); the files in this
directory do not change the development.

The fork itself changes the development in one place. Five theorems --
`Supports.choose` and `Supports.pair` in `Review/formal/BitBranch.lean`,
`Supports.collect` in `BitLoop.lean`, `one_step` and `walk` in `BitIteration.lean`
-- close a storage bound with `omega`. Their proofs now `generalize budget M` and
`fee (2*M+2)` to opaque variables first. The statements are unchanged, and the
theorems still depend on exactly `propext`, `Classical.choice` and `Quot.sound`.
The reason is the checker: Lean's kernel accepts either proof, but the checker
pico-lean runs inside the guest unfolded both definitions while checking the
original `omega` certificates, expanded their literals into unary arithmetic, and
needed several times the guest's memory; on pico-lean's current `main` each of
the five is a single segment of about 6,400 chunks, past what one proof admits.
Because those three source files differ from upstream, `shasum -a 256 -c
PROOF.sha256` and `verification/public-rebuild/sources.sha256` report them as
FAILED in this fork. Like everything else here, this takes no position on whether
the theorems hold.

```sh
lake exe cache get      # required, or Mathlib builds from source
lake build              # the development's 880 modules, plus Mathlib

pico-lean prove --execute-only \
  --theorem elliptic_logarithm_search \
  --challenge Example/Challenge.lean \
  --out out --refresh-env --no-verifier-challenge \
  $(sed 's/^/--public-module /' Example/public-modules.txt) \
  Example/MyProof.lean
```

That prints the guest's heap estimate, the cycle and chunk counts, and whether the
committed statement matches the challenge's. To measure the heap peak and the
stack floor directly, feed the three `.bin` files it leaves in `out/private/` to
`pico-lean __precheck`, with `ulimit -s` set to the stack you want to test.

A full `prove` needs a CUDA build of pico-lean. Measured in December 2026 on
pico-lean's `main`, which checks a proof in segments: the planner cuts this proof
into 64 segments, and the largest needs about 717 chunks of 2^23 rows and 124 MiB of
the guest's 1,909 MiB, within what one Pico proof admits (about 1,745 chunks).
