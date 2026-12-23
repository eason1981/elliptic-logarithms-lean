# Reproducing the pico-lean measurement

These files let anyone re-run the measurements this fork was made for. They are
inputs to [pico-lean](https://github.com/brevis-network/pico-lean); nothing here
changes the development itself.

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
