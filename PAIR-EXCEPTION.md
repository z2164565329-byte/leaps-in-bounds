# One exceptional pair in an admissible tuple

**At 25 shifts there is a cost to minimizing the second largest distance.** A set of 25 admissible shifts can fit in a span of 110. If all but one of its 300 pairwise distances are at most 106, its span must be **at least 112**. Both optima are attained, but never together. For every other size from 4 to 50 the two minima can be attained simultaneously.

An admissible set of shifts omits some residue modulo every prime. Write $H(k)$ for the least diameter of such a set of $k$ distinct shifts. Write $B(k)$ for the least cutoff such that some admissible set of that size has at most one unordered pair farther apart. There is **no diameter restriction** in the second optimization.

## The 25-point example

```text
0 6 10 12 16 22 24 30 34 36 40 42 52 54 64 66 72 76 82 84 90 94 100 106 112
```

Only the endpoints are more than 106 apart. Every other point lies in [6, 106]. The proofs [`exact25` and `needExtraRoom`](formal/LeapsInBounds/Proofs/OneExceptionalPair.lean) rule out a cutoff of 105 even with unlimited span, and a cutoff of 106 with span below 112. Compare [the ordinary diameter problem](EXACT-TUPLES.md).

## Why allow one exception?

Consider any set of marked positions in the tuple, for example the sites landing on primes in a translate. Fix a pair in advance. Count the marked sites, then subtract one when both sites of the pair are marked. A corrected score above one forces a pair at distance at most $B$ for **every** possible marking if and only if all pairs at distance greater than $B$ are the chosen pair.

[PairScore.lean](formal/LeapsInBounds/Proofs/PairScore.lean) proves this criterion in both directions, its equivalence after optimizing the pair, and the corresponding implication for finite nonnegative weighted sums. No distributional claim is made about the marked sets.

At size 40 the ordinary minimum is 186, attained by the [PrimeGaps186 tuple](https://github.com/openai/PrimeGaps186/blob/61340d0b74163003b32756bb16e91d9209a5e330/Challenge.lean#L937-L940). The one-pair minimum is 184. A smaller cutoff cannot follow from this one-pair test alone if it must work for arbitrary markings. Establishing positive weighted excess for primes is a separate analytic problem. These numbers are **not** bounds obtained here on consecutive prime gaps.

## How the lower bounds are proved

For a hypothetical cutoff $B < H(k)$, the two endpoints must be the exceptional pair. Translate them to $0,d$. All other points lie in $[d-B,B]$. Removing the endpoints leaves an admissible set of size $k-2$, so

$$H(k) \le d \le 2B-H(k-2).$$

This restricts the search even for sets of unrestricted span. For each remaining $d$, start the residue-class search of [Luca Franco's proof for 50 shifts](formal/LeapsInBounds/Proofs/AdmissibleTuple50.lean) on the mask consisting of the two endpoints and the permitted middle interval. The ordinary lower bounds are [verified separately](EXACT-TUPLES.md). The upper bounds give explicit sets and a residue witness via a translate coprime to $k!$.

## Reproduce

Using the pinned Lean 4.36.0 toolchain at this revision, run

```sh
cd formal
lake exe cache get
lake build LeapsInBounds.Statements.PairSpecification LeapsInBounds.Proofs.OneExceptionalPair LeapsInBounds.Proofs.PairScore
lake env lean --tstack=65536 -j1 --run ../scripts/check_lean.lean ../replay-pairs.json
```

The [48 entries](replay-pairs.json) check the 47 least values and the forced-span theorem against [independent specifications](formal/LeapsInBounds/Statements/PairSpecification.lean). The expected checker output is `{}`. The three general score lemmas are compiled separately. All use only standard Lean axioms.

## Values and witness spans

The final column gives the span of the explicit witness in the [Lean proof](formal/LeapsInBounds/Proofs/OneExceptionalPair.lean).

| Shifts | H(k) | B(k) | Witness span |
|---:|---:|---:|---:|
| 4 | 8 | 6 | 8 |
| 5 | 12 | 10 | 12 |
| 6 | 16 | 12 | 16 |
| 7 | 20 | 18 | 20 |
| 8 | 26 | 24 | 26 |
| 9 | 30 | 28 | 30 |
| 10 | 32 | 30 | 32 |
| 11 | 36 | 34 | 36 |
| 12 | 42 | 40 | 42 |
| 13 | 48 | 46 | 48 |
| 14 | 50 | 48 | 50 |
| 15 | 56 | 54 | 56 |
| 16 | 60 | 58 | 60 |
| 17 | 66 | 62 | 66 |
| 18 | 70 | 66 | 70 |
| 19 | 76 | 72 | 76 |
| 20 | 80 | 78 | 80 |
| 21 | 84 | 82 | 84 |
| 22 | 90 | 86 | 90 |
| 23 | 94 | 90 | 94 |
| 24 | 100 | 96 | 100 |
| 25 | 110 | 106 | 112 |
| 26 | 114 | 112 | 114 |
| 27 | 120 | 118 | 120 |
| 28 | 126 | 122 | 126 |
| 29 | 130 | 126 | 130 |
| 30 | 136 | 132 | 136 |
| 31 | 140 | 138 | 140 |
| 32 | 146 | 144 | 146 |
| 33 | 152 | 150 | 152 |
| 34 | 156 | 154 | 156 |
| 35 | 158 | 156 | 158 |
| 36 | 162 | 160 | 162 |
| 37 | 168 | 166 | 168 |
| 38 | 176 | 174 | 176 |
| 39 | 182 | 180 | 182 |
| 40 | 186 | 184 | 186 |
| 41 | 188 | 186 | 188 |
| 42 | 196 | 192 | 196 |
| 43 | 200 | 198 | 200 |
| 44 | 210 | 208 | 210 |
| 45 | 212 | 210 | 212 |
| 46 | 216 | 214 | 216 |
| 47 | 226 | 222 | 226 |
| 48 | 236 | 234 | 236 |
| 49 | 240 | 238 | 240 |
| 50 | 246 | 244 | 246 |

Independent research by z2164565329-byte with OpenAI Codex, 28 December 2026 UTC. This branch builds on the Leaps in Bounds repository. It does not change the upstream register or claim priority for the numerical values.
