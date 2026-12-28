# Exact admissible diameters from 2 to 50

**Every admissible set of 40 shifts has diameter at least 186.** The 40 shifts in [OpenAI's PrimeGaps186](https://github.com/openai/PrimeGaps186/blob/61340d0b74163003b32756bb16e91d9209a5e330/Challenge.lean#L937-L940) attain this bound. The 38 shifts in [Song and Yue, Theorem 4.1](https://arxiv.org/pdf/2612.03693#page=37) attain 176. Both constructions are checked here, together with their optimality.

An admissible tuple misses a residue class modulo every prime. Write $H(k)$ for the minimum diameter over all such sets of $k$ distinct integers. Translating the smallest shift to zero leaves the diameter and admissibility unchanged.

This is an independent verification of **known finite extremal values**. It says why simply swapping in a narrower admissible tuple of the same size cannot improve a diameter-based argument. It makes no assumption about the three analytic and numerical inputs of PrimeGaps186. It neither verifies those inputs nor establishes that any translate contains two primes.

## What the Lean kernel checks

* [48 new lower-bound declarations](formal/LeapsInBounds/Proofs/AdmissibleTupleSmall.lean) for sizes 2 through 49. The initial bit mask is shortened while the residue masks and exhaustive search from [Luca Franco's existing proof for 50](formal/LeapsInBounds/Proofs/AdmissibleTuple50.lean) stay fixed.
* [49 upper bounds and 49 least-value theorems](formal/LeapsInBounds/Proofs/AdmissibleTupleExact.lean). Every list has the specified number of distinct sites. A common translation makes the sites coprime to $k!$, simultaneously witnessing an omitted residue at every prime up to $k$. Larger primes follow by counting.
* The remaining 47 lists were taken from [the repository's existing witnesses](certificates/admissible-tuple). See [the references in Leaps in Bounds](literature/bounds/admissible-tuple.csv), including Smith and Clark–Jarvis, for the known values. No priority for those values is claimed.

## Reproduce

Use the pinned Lean 4.36.0 toolchain in this checkout.

```sh
cd formal
lake exe cache get
lake build LeapsInBounds.Proofs.AdmissibleTupleExact
lake env lean --tstack=65536 -j1 --run ../scripts/check_lean.lean ../replay-exact.json
```

The [98 entries](replay-exact.json) match the lower and upper statements for all 49 sizes. The checker replays the proof modules in the kernel. It returned `{}` locally. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. Check the JSON itself, since an exit status of zero alone does not rule out a reported error.

| Size | Exact diameter | Theorem |
|---:|---:|:---|
| 2 | 2 | `AdmissibleTupleExact.exact2` |
| 3 | 6 | `AdmissibleTupleExact.exact3` |
| 4 | 8 | `AdmissibleTupleExact.exact4` |
| 5 | 12 | `AdmissibleTupleExact.exact5` |
| 6 | 16 | `AdmissibleTupleExact.exact6` |
| 7 | 20 | `AdmissibleTupleExact.exact7` |
| 8 | 26 | `AdmissibleTupleExact.exact8` |
| 9 | 30 | `AdmissibleTupleExact.exact9` |
| 10 | 32 | `AdmissibleTupleExact.exact10` |
| 11 | 36 | `AdmissibleTupleExact.exact11` |
| 12 | 42 | `AdmissibleTupleExact.exact12` |
| 13 | 48 | `AdmissibleTupleExact.exact13` |
| 14 | 50 | `AdmissibleTupleExact.exact14` |
| 15 | 56 | `AdmissibleTupleExact.exact15` |
| 16 | 60 | `AdmissibleTupleExact.exact16` |
| 17 | 66 | `AdmissibleTupleExact.exact17` |
| 18 | 70 | `AdmissibleTupleExact.exact18` |
| 19 | 76 | `AdmissibleTupleExact.exact19` |
| 20 | 80 | `AdmissibleTupleExact.exact20` |
| 21 | 84 | `AdmissibleTupleExact.exact21` |
| 22 | 90 | `AdmissibleTupleExact.exact22` |
| 23 | 94 | `AdmissibleTupleExact.exact23` |
| 24 | 100 | `AdmissibleTupleExact.exact24` |
| 25 | 110 | `AdmissibleTupleExact.exact25` |
| 26 | 114 | `AdmissibleTupleExact.exact26` |
| 27 | 120 | `AdmissibleTupleExact.exact27` |
| 28 | 126 | `AdmissibleTupleExact.exact28` |
| 29 | 130 | `AdmissibleTupleExact.exact29` |
| 30 | 136 | `AdmissibleTupleExact.exact30` |
| 31 | 140 | `AdmissibleTupleExact.exact31` |
| 32 | 146 | `AdmissibleTupleExact.exact32` |
| 33 | 152 | `AdmissibleTupleExact.exact33` |
| 34 | 156 | `AdmissibleTupleExact.exact34` |
| 35 | 158 | `AdmissibleTupleExact.exact35` |
| 36 | 162 | `AdmissibleTupleExact.exact36` |
| 37 | 168 | `AdmissibleTupleExact.exact37` |
| 38 | 176 | `AdmissibleTupleExact.exact38` |
| 39 | 182 | `AdmissibleTupleExact.exact39` |
| 40 | 186 | `AdmissibleTupleExact.exact40` |
| 41 | 188 | `AdmissibleTupleExact.exact41` |
| 42 | 196 | `AdmissibleTupleExact.exact42` |
| 43 | 200 | `AdmissibleTupleExact.exact43` |
| 44 | 210 | `AdmissibleTupleExact.exact44` |
| 45 | 212 | `AdmissibleTupleExact.exact45` |
| 46 | 216 | `AdmissibleTupleExact.exact46` |
| 47 | 226 | `AdmissibleTupleExact.exact47` |
| 48 | 236 | `AdmissibleTupleExact.exact48` |
| 49 | 240 | `AdmissibleTupleExact.exact49` |
| 50 | 246 | `AdmissibleTupleExact.exact50` |

Independent research branch by z2164565329-byte with OpenAI Codex, 2026-12-28. The branch is based on [Leaps in Bounds at 03346de](https://github.com/daniel-munro/leaps-in-bounds/tree/03346de26cc8215f82551a311bca620c799d6850). It does not change the site's parameter range or its verification manifest.
