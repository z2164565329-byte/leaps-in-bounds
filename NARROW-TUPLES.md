# Narrower admissible tuples at 45 sizes

**[z2164565329-byte](https://github.com/z2164565329-byte) with OpenAI Codex · 28 December 2026 UTC**

We give 45 explicit constructions of smaller diameter than the corresponding
entries in [Andrew Sutherland's MIT table](https://math.mit.edu/~primegaps/).
For example, **4,031 different integers fit in [0, 36,900]** while missing at least
one residue class modulo every prime. The table lists 36,916 for this size.
Each bound below is a separate Lean 4 theorem, checked without extra axioms.

[Data 1](narrow-tuples.txt) · [Data 2](narrow-tuples-2.txt) · [Python checker](verify_narrow.py) · [Lean proof of the verification rule](formal/LeapsInBounds/Proofs/NarrowCertificate.lean)

## What the numbers mean

For any prime p, if a tuple covers all residues modulo p, every translate
contains a multiple of p. Once the translate is large enough, it cannot consist
entirely of primes. An admissible tuple avoids every such local obstruction.
The prime k-tuples conjecture predicts infinitely many all-prime translates
of each admissible tuple. The [bounded prime gaps method](https://arxiv.org/abs/1311.4600)
uses admissible tuples to obtain translates containing at least two primes.

These are upper bounds on the minimum possible diameter H(k). They do not
settle optimality or give a new bound on gaps between consecutive primes.
The comparison is with the MIT table retrieved on 28 December 2026 UTC.
This personal research branch makes no claim of priority over all other work,
acceptance by MIT, or inclusion in the upstream Leaps in Bounds database.

## Results

The earlier diameters link to the original data. The last column links
to the files containing the new proofs. Several rows come from contiguous
subsets of larger constructions.

| Size k | MIT diameter | New upper bound | Saved | MIT attribution | Lean |
| ---: | ---: | ---: | ---: | :--- | :--- |
| 1587 | [13128](https://math.mit.edu/~primegaps/tuples/admissible_1587_13128.txt) | **13126** | 2 | Engelsma (2013-06-27) | [upper1587](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 2528 | [22070](https://math.mit.edu/~primegaps/tuples/admissible_2528_22070.txt) | **22068** | 2 | Sutherland (2013-06-27) | [upper2528](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2850 | [25156](https://math.mit.edu/~primegaps/tuples/admissible_2850_25156.txt) | **25154** | 2 | Sutherland (2013-06-27) | [upper2850](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2934 | [25970](https://math.mit.edu/~primegaps/tuples/admissible_2934_25970.txt) | **25962** | 8 | xfxie (2013-07-04) | [upper2934](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2935 | [25980](https://math.mit.edu/~primegaps/tuples/admissible_2935_25980.txt) | **25978** | 2 | xfxie (2013-07-04) | [upper2935](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2969 | [26314](https://math.mit.edu/~primegaps/tuples/admissible_2969_26314.txt) | **26312** | 2 | Sutherland (2013-06-27) | [upper2969](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3059 | [27232](https://math.mit.edu/~primegaps/tuples/admissible_3059_27232.txt) | **27230** | 2 | Engelsma (2013-06-27) | [upper3059](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3360 | [30138](https://math.mit.edu/~primegaps/tuples/admissible_3360_30138.txt) | **30136** | 2 | Sutherland (2013-06-27) | [upper3360](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3368 | [30226](https://math.mit.edu/~primegaps/tuples/admissible_3368_30226.txt) | **30224** | 2 | xfxie (2016-08-13) | [upper3368](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3459 | [31162](https://math.mit.edu/~primegaps/tuples/admissible_3459_31162.txt) | **31160** | 2 | Sutherland (2013-06-27) | [upper3459](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3472 | [31286](https://math.mit.edu/~primegaps/tuples/admissible_3472_31286.txt) | **31284** | 2 | xfxie (2013-08-13) | [upper3472](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3567 | [32244](https://math.mit.edu/~primegaps/tuples/admissible_3567_32244.txt) | **32238** | 6 | Engelsma (2013-06-27) | [upper3567](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3568 | [32252](https://math.mit.edu/~primegaps/tuples/admissible_3568_32252.txt) | **32250** | 2 | Engelsma (2013-06-27) | [upper3568](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3569 | [32262](https://math.mit.edu/~primegaps/tuples/admissible_3569_32262.txt) | **32256** | 6 | Engelsma (2013-06-27) | [upper3569](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3570 | [32270](https://math.mit.edu/~primegaps/tuples/admissible_3570_32270.txt) | **32268** | 2 | Engelsma (2013-06-27) | [upper3570](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3954 | [36158](https://math.mit.edu/~primegaps/tuples/admissible_3954_36158.txt) | **36156** | 2 | Engelsma (2013-06-27) | [upper3954](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3955 | [36168](https://math.mit.edu/~primegaps/tuples/admissible_3955_36168.txt) | **36166** | 2 | Sutherland (2013-06-27) | [upper3955](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3956 | [36180](https://math.mit.edu/~primegaps/tuples/admissible_3956_36180.txt) | **36178** | 2 | Sutherland (2013-06-27) | [upper3956](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4002 | [36644](https://math.mit.edu/~primegaps/tuples/admissible_4002_36644.txt) | **36642** | 2 | Sutherland (2013-06-28) | [upper4002](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4006 | [36672](https://math.mit.edu/~primegaps/tuples/admissible_4006_36672.txt) | **36670** | 2 | Sutherland (2013-07-02) | [upper4006](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4026 | [36866](https://math.mit.edu/~primegaps/tuples/admissible_4026_36866.txt) | **36860** | 6 | xfxie (2013-06-29) | [upper4026](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4029 | [36888](https://math.mit.edu/~primegaps/tuples/admissible_4029_36888.txt) | **36882** | 6 | xfxie (2013-06-29) | [upper4029](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4030 | [36898](https://math.mit.edu/~primegaps/tuples/admissible_4030_36898.txt) | **36890** | 8 | xfxie (2013-06-29) | [upper4030](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4031 | [36916](https://math.mit.edu/~primegaps/tuples/admissible_4031_36916.txt) | **36900** | 16 | Sutherland (2013-06-27) | [upper4031](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4032 | [36928](https://math.mit.edu/~primegaps/tuples/admissible_4032_36928.txt) | **36916** | 12 | Sutherland (2013-06-27) | [upper4032](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4033 | [36936](https://math.mit.edu/~primegaps/tuples/admissible_4033_36936.txt) | **36934** | 2 | xfxie (2013-08-11) | [upper4033](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4088 | [37492](https://math.mit.edu/~primegaps/tuples/admissible_4088_37492.txt) | **37490** | 2 | Engelsma (2013-07-14) | [upper4088](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4091 | [37528](https://math.mit.edu/~primegaps/tuples/admissible_4091_37528.txt) | **37524** | 4 | Sutherland (2013-06-27) | [upper4091](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4093 | [37550](https://math.mit.edu/~primegaps/tuples/admissible_4093_37550.txt) | **37548** | 2 | Engelsma (2013-06-27) | [upper4093](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4112 | [37726](https://math.mit.edu/~primegaps/tuples/admissible_4112_37726.txt) | **37724** | 2 | Sutherland (2013-06-29) | [upper4112](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4161 | [38250](https://math.mit.edu/~primegaps/tuples/admissible_4161_38250.txt) | **38248** | 2 | Sutherland (2013-07-06) | [upper4161](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4280 | [39468](https://math.mit.edu/~primegaps/tuples/admissible_4280_39468.txt) | **39466** | 2 | Sutherland (2013-06-27) | [upper4280](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4629 | [43026](https://math.mit.edu/~primegaps/tuples/admissible_4629_43026.txt) | **43024** | 2 | Sutherland (2013-06-30) | [upper4629](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4632 | [43056](https://math.mit.edu/~primegaps/tuples/admissible_4632_43056.txt) | **43054** | 2 | Sutherland (2013-06-30) | [upper4632](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4633 | [43064](https://math.mit.edu/~primegaps/tuples/admissible_4633_43064.txt) | **43062** | 2 | Sutherland (2013-06-30) | [upper4633](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4634 | [43076](https://math.mit.edu/~primegaps/tuples/admissible_4634_43076.txt) | **43074** | 2 | xfxie (2016-08-13) | [upper4634](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4635 | [43088](https://math.mit.edu/~primegaps/tuples/admissible_4635_43088.txt) | **43080** | 8 | Sutherland (2013-06-29) | [upper4635](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4636 | [43100](https://math.mit.edu/~primegaps/tuples/admissible_4636_43100.txt) | **43088** | 12 | Engelsma (2016-08-27) | [upper4636](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4637 | [43112](https://math.mit.edu/~primegaps/tuples/admissible_4637_43112.txt) | **43104** | 8 | Sutherland (2013-06-29) | [upper4637](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4638 | [43126](https://math.mit.edu/~primegaps/tuples/admissible_4638_43126.txt) | **43112** | 14 | Sutherland (2013-07-29) | [upper4638](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4639 | [43140](https://math.mit.edu/~primegaps/tuples/admissible_4639_43140.txt) | **43134** | 6 | Sutherland (2013-07-29) | [upper4639](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4640 | [43146](https://math.mit.edu/~primegaps/tuples/admissible_4640_43146.txt) | **43140** | 6 | Sutherland (2013-07-29) | [upper4640](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4641 | [43158](https://math.mit.edu/~primegaps/tuples/admissible_4641_43158.txt) | **43156** | 2 | Sutherland (2013-07-29) | [upper4641](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4642 | [43166](https://math.mit.edu/~primegaps/tuples/admissible_4642_43166.txt) | **43164** | 2 | Sutherland (2013-07-29) | [upper4642](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4660 | [43352](https://math.mit.edu/~primegaps/tuples/admissible_4660_43352.txt) | **43350** | 2 | xfxie (2013-06-29) | [upper4660](formal/LeapsInBounds/Proofs/NarrowD.lean) |

## Check with Python

From the repository root, using Python 3.9 or later with no extra packages,
verify all the tuples and compare the coordinates with the Lean proof inputs.

```sh
python verify_narrow.py --lean
python verify_narrow.py --show 4031
```

The second command prints the indicated tuple, one position per line.
Each data block starts with its size and diameter, followed by its positions
in increasing order. Blank lines separate blocks. The checker tests endpoints,
distinctness and every prime up to the tuple size. A larger prime has more
classes than there are positions. Each construction was also checked locally
with the upstream [admissible tuple verifier](scripts/certificates/families/admissible_tuple.py).

## Replay with Lean

The shared [verification theorem](formal/LeapsInBounds/Proofs/NarrowCertificate.lean)
proves the upper bound as defined in the unmodified
[statement](formal/LeapsInBounds/Statements/AdmissibleTuple.lean).
Each proof uses four integers. One packs the sorted positions in 16-bit slots.
A translation a encodes all missed classes by the Chinese remainder theorem.
The modulus m satisfies k! ∣ m⁶⁴. The last witness is an inverse modulo m
of the product of all translated positions. A prime p ≤ k must divide m,
so none of the positions can be −a modulo p. The kernel checks the complete
argument, including the packed data, using `decide +kernel`.

The pinned toolchain is Lean 4.36.0. Starting in the repository root,
the following commands build the proof files and use the project's
[checker](scripts/check_lean.lean) to replay declarations, match the
claimed statements and audit axioms. Expected output from the last command
is an empty JSON object.

```sh
cd formal
lake exe cache get
lake build LeapsInBounds.Statements.AdmissibleTuple
p=LeapsInBounds/Proofs
mkdir -p ".lake/build/lib/lean/$p"
for mod in NarrowCertificate NarrowA NarrowB NarrowC NarrowD
do
  lake env lean --tstack=65536 -j1 -o ".lake/build/lib/lean/$p/$mod.olean" "$p/$mod.lean" || exit 1
done
lake env lean --tstack=65536 -j1 --run ../scripts/check_lean.lean ../replay-narrow.json
```

## Search method

We worked at half scale, sieving translated intervals by small primes,
then searching for a missing class for every remaining prime. A tabu search
changes one class at a time, tracking the sites it rules out and those it
releases. The endpoints remain fixed. Doubling the survivors enforces
the parity condition. We examined contiguous subtuples and translated
their first positions to zero to find further improvements.

The search is heuristic. Its output is checked independently, so reproducing
the search is unnecessary for verification.
