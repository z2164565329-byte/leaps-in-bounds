# Narrower admissible tuples at 8 sizes

**Constructions by [z2164565329-byte](https://github.com/z2164565329-byte) with OpenAI Codex, 28 December 2026 (UTC).**

For example, 3,567 different integers fit in `[0, 32238]` and omit a residue class
modulo every prime. This improves the diameter in the
[MIT table of narrow admissible tuples](https://math.mit.edu/~primegaps/) by six.

| Size k | MIT diameter | New upper bound for H(k) | Saved | MIT attribution |
| ---: | ---: | ---: | ---: | :--- |
| 1587 | [13128](https://math.mit.edu/~primegaps/tuples/admissible_1587_13128.txt) | **13126** | 2 | Engelsma (2013-06-27) |
| 3567 | [32244](https://math.mit.edu/~primegaps/tuples/admissible_3567_32244.txt) | **32238** | 6 | Engelsma (2013-06-27) |
| 3568 | [32252](https://math.mit.edu/~primegaps/tuples/admissible_3568_32252.txt) | **32250** | 2 | Engelsma (2013-06-27) |
| 3569 | [32262](https://math.mit.edu/~primegaps/tuples/admissible_3569_32262.txt) | **32256** | 6 | Engelsma (2013-06-27) |
| 3570 | [32270](https://math.mit.edu/~primegaps/tuples/admissible_3570_32270.txt) | **32268** | 2 | Engelsma (2013-06-27) |
| 3954 | [36158](https://math.mit.edu/~primegaps/tuples/admissible_3954_36158.txt) | **36156** | 2 | Engelsma (2013-06-27) |
| 3955 | [36168](https://math.mit.edu/~primegaps/tuples/admissible_3955_36168.txt) | **36166** | 2 | Sutherland (2013-06-27) |
| 3956 | [36180](https://math.mit.edu/~primegaps/tuples/admissible_3956_36180.txt) | **36178** | 2 | Sutherland (2013-06-27) |

The comparison is with the MIT table as retrieved on 28 December 2026 UTC.
The links in the table point to the earlier witnesses. These claims concern upper
bounds. Optimality, global priority and inclusion in the MIT table remain open.

## Verify the constructions

Save [narrow-tuples.txt](narrow-tuples.txt) and [verify_narrow.py](verify_narrow.py)
in the same directory, then run the following command with Python 3.9 or later.

```sh
python verify_narrow.py
```

The data file has one block per size, separated by blank lines. The first
line gives the cardinality and diameter. All remaining lines list positions
in increasing order. The checker tests distinctness, endpoints and every
prime up to the cardinality by direct enumeration. A larger prime has more
classes than there are positions. The witness checker in
[Leaps in Bounds](https://github.com/daniel-munro/leaps-in-bounds/blob/1e939febe3753070c219613f464ad75a5fa5431a/scripts/certificates/families/admissible_tuple.py)
was also run locally on each construction.

## How they were found

We targeted intervals narrower than the entries in Andrew Sutherland's table.
We worked at half scale, sieved translated intervals by small primes, then
searched for a missing class for each remaining prime. A tabu search changes
one class at a time and tracks both the sites it rules out and those it releases.
The endpoints stay fixed. The survivors are doubled to clear the parity condition.
Checking all contiguous subtuples gives additional improvements after translating
their first positions to zero.

* 3567 uses positions 3 through 3569 of the 3570-tuple.
* 3568 uses positions 1 through 3568 of the 3570-tuple.
* 3569 uses positions 1 through 3569 of the 3570-tuple.
* 3954 uses positions 2 through 3955 of the 3955-tuple.

## Why this problem occurs in prime gaps

If the positions cover every residue modulo some prime p, every translate
contains a multiple of p. Far enough out, that rules out having only primes.
Admissibility removes these local obstructions. The [prime k-tuples conjecture](https://mathworld.wolfram.com/PrimeConstellation.html)
predicts infinitely many all-prime translates for each admissible set.
The constructions prove the finite combinatorial bounds in the table. They do
not establish that conjecture or improve a bound for pairs of consecutive primes.

This is a research branch of a personal fork. The table and data here are independent
of the upstream project's published database.
