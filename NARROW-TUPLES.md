# Narrower admissible tuples at 247 sizes

**[z2164565329-byte](https://github.com/z2164565329-byte) with OpenAI Codex · 28 December 2026 UTC**

We give 247 explicit constructions of smaller diameter than the corresponding
entries in [Andrew Sutherland's MIT table](https://math.mit.edu/~primegaps/).
For example, **3,426 different integers fit in [0, 30,792]** while missing at least
one residue class modulo every prime. The table lists 30,810 for this size.
Each bound below is a separate Lean 4 theorem, checked without extra axioms.

[Data 1](narrow-tuples.txt) · [Data 2](narrow-tuples-2.txt) · [Data 3](narrow-tuples-3.txt) · [Data 4](narrow-tuples-4.txt) · [Data 5](narrow-tuples-5.txt) · [Data 6](narrow-tuples-6.txt) · [Data 7](narrow-tuples-7.txt) · [Data 8](narrow-tuples-8.txt) · [Data 9](narrow-tuples-9.txt) · [Data 10](narrow-tuples-10.txt) · [Data 11](narrow-tuples-11.txt) · [Python checker](verify_narrow.py) · [Lean proof of the verification rule](formal/LeapsInBounds/Proofs/NarrowCertificate.lean)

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

The largest reduction is **18**, for 3426 positions. The table below
highlights every construction that saves at least 16.

| k | Earlier diameter | New diameter |
|---:|---:|---:|
| 3426 | 30810 | 30792 |
| 4031 | 36916 | 36900 |
| 4165 | 38304 | 38288 |
| 4656 | 43306 | 43290 |
| 4659 | 43344 | 43328 |
| 4957 | 46354 | 46338 |

Compared with [our earlier set of 210 sizes](https://github.com/z2164565329-byte/leaps-in-bounds/blob/6d12dcc4db2e9144c307cb643bf9ce1956172b1b/NARROW-TUPLES.md),
this version adds **37** new sizes and tightens **11** of the earlier entries.
[Upstream submission #956](https://github.com/daniel-munro/leaps-in-bounds/pull/956)
covers sizes 4029 through 4033 with one shared construction. This table
includes a further reduction for 4033.

The earlier diameters link to the original data. The last column links
to the files containing the new proofs. Several rows come from contiguous
subsets of larger constructions.

| Size k | MIT diameter | New upper bound | Saved | MIT attribution | Lean |
| ---: | ---: | ---: | ---: | :--- | :--- |
| 1493 | [12258](https://math.mit.edu/~primegaps/tuples/admissible_1493_12258.txt) | **12254** | 4 | Sutherland (2013-06-27) | [upper1493](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 1585 | [13110](https://math.mit.edu/~primegaps/tuples/admissible_1585_13110.txt) | **13106** | 4 | Engelsma (2013-06-27) | [upper1585](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 1587 | [13128](https://math.mit.edu/~primegaps/tuples/admissible_1587_13128.txt) | **13126** | 2 | Engelsma (2013-06-27) | [upper1587](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 1763 | [14766](https://math.mit.edu/~primegaps/tuples/admissible_1763_14766.txt) | **14760** | 6 | Sutherland (2013-06-29) | [upper1763](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 1974 | [16742](https://math.mit.edu/~primegaps/tuples/admissible_1974_16742.txt) | **16740** | 2 | Engelsma (2013-06-27) | [upper1974](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 1976 | [16764](https://math.mit.edu/~primegaps/tuples/admissible_1976_16764.txt) | **16760** | 4 | xfxie (2019-02-05) | [upper1976](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2015 | [17114](https://math.mit.edu/~primegaps/tuples/admissible_2015_17114.txt) | **17112** | 2 | Engelsma (2013-06-27) | [upper2015](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2016 | [17120](https://math.mit.edu/~primegaps/tuples/admissible_2016_17120.txt) | **17118** | 2 | xfxie (2013-06-29) | [upper2016](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2017 | [17130](https://math.mit.edu/~primegaps/tuples/admissible_2017_17130.txt) | **17128** | 2 | Engelsma (2013-06-27) | [upper2017](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2018 | [17136](https://math.mit.edu/~primegaps/tuples/admissible_2018_17136.txt) | **17134** | 2 | Engelsma (2013-06-27) | [upper2018](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2019 | [17142](https://math.mit.edu/~primegaps/tuples/admissible_2019_17142.txt) | **17140** | 2 | xfxie (2013-06-29) | [upper2019](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2030 | [17250](https://math.mit.edu/~primegaps/tuples/admissible_2030_17250.txt) | **17248** | 2 | Engelsma (2013-06-27) | [upper2030](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2137 | [18264](https://math.mit.edu/~primegaps/tuples/admissible_2137_18264.txt) | **18262** | 2 | Engelsma (2013-06-27) | [upper2137](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2321 | [20050](https://math.mit.edu/~primegaps/tuples/admissible_2321_20050.txt) | **20046** | 4 | Sutherland (2013-06-29) | [upper2321](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2322 | [20058](https://math.mit.edu/~primegaps/tuples/admissible_2322_20058.txt) | **20056** | 2 | xfxie (2013-07-13) | [upper2322](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 2404 | [20852](https://math.mit.edu/~primegaps/tuples/admissible_2404_20852.txt) | **20850** | 2 | Sutherland (2013-06-28) | [upper2404](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2405 | [20866](https://math.mit.edu/~primegaps/tuples/admissible_2405_20866.txt) | **20864** | 2 | Sutherland (2013-06-27) | [upper2405](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2485 | [21642](https://math.mit.edu/~primegaps/tuples/admissible_2485_21642.txt) | **21640** | 2 | Sutherland (2013-06-27) | [upper2485](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2526 | [22042](https://math.mit.edu/~primegaps/tuples/admissible_2526_22042.txt) | **22040** | 2 | Sutherland (2013-06-27) | [upper2526](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2527 | [22054](https://math.mit.edu/~primegaps/tuples/admissible_2527_22054.txt) | **22050** | 4 | Sutherland (2013-06-27) | [upper2527](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2528 | [22070](https://math.mit.edu/~primegaps/tuples/admissible_2528_22070.txt) | **22064** | 6 | Sutherland (2013-06-27) | [upper2528](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2529 | [22078](https://math.mit.edu/~primegaps/tuples/admissible_2529_22078.txt) | **22074** | 4 | Sutherland (2013-06-27) | [upper2529](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2530 | [22088](https://math.mit.edu/~primegaps/tuples/admissible_2530_22088.txt) | **22080** | 8 | Sutherland (2013-06-27) | [upper2530](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2531 | [22098](https://math.mit.edu/~primegaps/tuples/admissible_2531_22098.txt) | **22094** | 4 | Sutherland (2013-06-27) | [upper2531](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2603 | [22782](https://math.mit.edu/~primegaps/tuples/admissible_2603_22782.txt) | **22780** | 2 | Engelsma (2013-06-27) | [upper2603](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2837 | [25024](https://math.mit.edu/~primegaps/tuples/admissible_2837_25024.txt) | **25020** | 4 | Sutherland (2013-06-27) | [upper2837](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2850 | [25156](https://math.mit.edu/~primegaps/tuples/admissible_2850_25156.txt) | **25154** | 2 | Sutherland (2013-06-27) | [upper2850](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2852 | [25176](https://math.mit.edu/~primegaps/tuples/admissible_2852_25176.txt) | **25170** | 6 | Sutherland (2013-06-27) | [upper2852](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2853 | [25186](https://math.mit.edu/~primegaps/tuples/admissible_2853_25186.txt) | **25182** | 4 | Sutherland (2013-06-27) | [upper2853](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2865 | [25300](https://math.mit.edu/~primegaps/tuples/admissible_2865_25300.txt) | **25296** | 4 | Sutherland (2013-06-27) | [upper2865](formal/LeapsInBounds/Proofs/NarrowK.lean) |
| 2934 | [25970](https://math.mit.edu/~primegaps/tuples/admissible_2934_25970.txt) | **25962** | 8 | xfxie (2013-07-04) | [upper2934](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2935 | [25980](https://math.mit.edu/~primegaps/tuples/admissible_2935_25980.txt) | **25978** | 2 | xfxie (2013-07-04) | [upper2935](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2940 | [26030](https://math.mit.edu/~primegaps/tuples/admissible_2940_26030.txt) | **26028** | 2 | Sutherland (2013-07-01) | [upper2940](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2964 | [26258](https://math.mit.edu/~primegaps/tuples/admissible_2964_26258.txt) | **26250** | 8 | xfxie (2013-06-29) | [upper2964](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 2965 | [26274](https://math.mit.edu/~primegaps/tuples/admissible_2965_26274.txt) | **26266** | 8 | xfxie (2013-06-29) | [upper2965](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 2969 | [26314](https://math.mit.edu/~primegaps/tuples/admissible_2969_26314.txt) | **26312** | 2 | Sutherland (2013-06-27) | [upper2969](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2970 | [26322](https://math.mit.edu/~primegaps/tuples/admissible_2970_26322.txt) | **26316** | 6 | Sutherland (2013-06-27) | [upper2970](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3025 | [26860](https://math.mit.edu/~primegaps/tuples/admissible_3025_26860.txt) | **26856** | 4 | Sutherland (2013-06-27) | [upper3025](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3059 | [27232](https://math.mit.edu/~primegaps/tuples/admissible_3059_27232.txt) | **27228** | 4 | Engelsma (2013-06-27) | [upper3059](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3160 | [28176](https://math.mit.edu/~primegaps/tuples/admissible_3160_28176.txt) | **28172** | 4 | Sutherland (2013-06-29) | [upper3160](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3166 | [28238](https://math.mit.edu/~primegaps/tuples/admissible_3166_28238.txt) | **28236** | 2 | Engelsma (2013-06-27) | [upper3166](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3167 | [28244](https://math.mit.edu/~primegaps/tuples/admissible_3167_28244.txt) | **28242** | 2 | Sutherland (2013-06-27) | [upper3167](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3174 | [28314](https://math.mit.edu/~primegaps/tuples/admissible_3174_28314.txt) | **28308** | 6 | Engelsma (2013-06-27) | [upper3174](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3218 | [28742](https://math.mit.edu/~primegaps/tuples/admissible_3218_28742.txt) | **28740** | 2 | Sutherland (2013-06-27) | [upper3218](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3234 | [28890](https://math.mit.edu/~primegaps/tuples/admissible_3234_28890.txt) | **28884** | 6 | Engelsma (2013-07-15) | [upper3234](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3235 | [28900](https://math.mit.edu/~primegaps/tuples/admissible_3235_28900.txt) | **28892** | 8 | Sutherland (2013-06-27) | [upper3235](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3247 | [29010](https://math.mit.edu/~primegaps/tuples/admissible_3247_29010.txt) | **29004** | 6 | Sutherland (2013-07-03) | [upper3247](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3271 | [29248](https://math.mit.edu/~primegaps/tuples/admissible_3271_29248.txt) | **29240** | 8 | Sutherland (2013-06-29) | [upper3271](formal/LeapsInBounds/Proofs/NarrowL.lean) |
| 3319 | [29732](https://math.mit.edu/~primegaps/tuples/admissible_3319_29732.txt) | **29730** | 2 | Engelsma (2013-12-14) | [upper3319](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3320 | [29748](https://math.mit.edu/~primegaps/tuples/admissible_3320_29748.txt) | **29744** | 4 | xfxie (2013-11-23) | [upper3320](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3360 | [30138](https://math.mit.edu/~primegaps/tuples/admissible_3360_30138.txt) | **30136** | 2 | Sutherland (2013-06-27) | [upper3360](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3368 | [30226](https://math.mit.edu/~primegaps/tuples/admissible_3368_30226.txt) | **30224** | 2 | xfxie (2016-08-13) | [upper3368](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3369 | [30240](https://math.mit.edu/~primegaps/tuples/admissible_3369_30240.txt) | **30236** | 4 | Sutherland (2013-06-27) | [upper3369](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3370 | [30252](https://math.mit.edu/~primegaps/tuples/admissible_3370_30252.txt) | **30246** | 6 | xfxie (2013-08-18) | [upper3370](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3371 | [30264](https://math.mit.edu/~primegaps/tuples/admissible_3371_30264.txt) | **30262** | 2 | Sutherland (2013-08-03) | [upper3371](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3416 | [30714](https://math.mit.edu/~primegaps/tuples/admissible_3416_30714.txt) | **30710** | 4 | Sutherland (2013-06-29) | [upper3416](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3417 | [30726](https://math.mit.edu/~primegaps/tuples/admissible_3417_30726.txt) | **30714** | 12 | Sutherland (2013-06-27) | [upper3417](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3420 | [30750](https://math.mit.edu/~primegaps/tuples/admissible_3420_30750.txt) | **30744** | 6 | Sutherland (2013-06-29) | [upper3420](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3421 | [30754](https://math.mit.edu/~primegaps/tuples/admissible_3421_30754.txt) | **30750** | 4 | Sutherland (2013-06-29) | [upper3421](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3422 | [30762](https://math.mit.edu/~primegaps/tuples/admissible_3422_30762.txt) | **30754** | 8 | xfxie (2013-06-29) | [upper3422](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3423 | [30774](https://math.mit.edu/~primegaps/tuples/admissible_3423_30774.txt) | **30762** | 12 | Sutherland (2013-06-27) | [upper3423](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3425 | [30792](https://math.mit.edu/~primegaps/tuples/admissible_3425_30792.txt) | **30788** | 4 | Sutherland (2013-06-27) | [upper3425](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3426 | [30810](https://math.mit.edu/~primegaps/tuples/admissible_3426_30810.txt) | **30792** | 18 | xfxie (2013-06-29) | [upper3426](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3427 | [30814](https://math.mit.edu/~primegaps/tuples/admissible_3427_30814.txt) | **30810** | 4 | xfxie (2013-06-29) | [upper3427](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3428 | [30822](https://math.mit.edu/~primegaps/tuples/admissible_3428_30822.txt) | **30814** | 8 | xfxie (2013-06-29) | [upper3428](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3429 | [30826](https://math.mit.edu/~primegaps/tuples/admissible_3429_30826.txt) | **30822** | 4 | xfxie (2013-06-29) | [upper3429](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3430 | [30832](https://math.mit.edu/~primegaps/tuples/admissible_3430_30832.txt) | **30826** | 6 | xfxie (2013-06-29) | [upper3430](formal/LeapsInBounds/Proofs/NarrowS.lean) |
| 3431 | [30846](https://math.mit.edu/~primegaps/tuples/admissible_3431_30846.txt) | **30832** | 14 | Sutherland (2013-06-29) | [upper3431](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3432 | [30850](https://math.mit.edu/~primegaps/tuples/admissible_3432_30850.txt) | **30846** | 4 | xfxie (2013-06-29) | [upper3432](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3433 | [30864](https://math.mit.edu/~primegaps/tuples/admissible_3433_30864.txt) | **30850** | 14 | Sutherland (2013-06-29) | [upper3433](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3434 | [30874](https://math.mit.edu/~primegaps/tuples/admissible_3434_30874.txt) | **30864** | 10 | Sutherland (2013-06-29) | [upper3434](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3435 | [30888](https://math.mit.edu/~primegaps/tuples/admissible_3435_30888.txt) | **30874** | 14 | Sutherland (2013-06-29) | [upper3435](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3452 | [31068](https://math.mit.edu/~primegaps/tuples/admissible_3452_31068.txt) | **31062** | 6 | Sutherland (2013-07-09) | [upper3452](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3453 | [31080](https://math.mit.edu/~primegaps/tuples/admissible_3453_31080.txt) | **31070** | 10 | Sutherland (2013-06-27) | [upper3453](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3457 | [31140](https://math.mit.edu/~primegaps/tuples/admissible_3457_31140.txt) | **31132** | 8 | Engelsma (2013-06-27) | [upper3457](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3458 | [31148](https://math.mit.edu/~primegaps/tuples/admissible_3458_31148.txt) | **31146** | 2 | Engelsma (2013-06-27) | [upper3458](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3459 | [31162](https://math.mit.edu/~primegaps/tuples/admissible_3459_31162.txt) | **31150** | 12 | Sutherland (2013-06-27) | [upper3459](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3460 | [31172](https://math.mit.edu/~primegaps/tuples/admissible_3460_31172.txt) | **31164** | 8 | Engelsma (2013-06-27) | [upper3460](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3461 | [31180](https://math.mit.edu/~primegaps/tuples/admissible_3461_31180.txt) | **31178** | 2 | Sutherland (2013-07-02) | [upper3461](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3464 | [31210](https://math.mit.edu/~primegaps/tuples/admissible_3464_31210.txt) | **31206** | 4 | Sutherland (2013-07-12) | [upper3464](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3465 | [31218](https://math.mit.edu/~primegaps/tuples/admissible_3465_31218.txt) | **31214** | 4 | Sutherland (2013-07-12) | [upper3465](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3472 | [31286](https://math.mit.edu/~primegaps/tuples/admissible_3472_31286.txt) | **31278** | 8 | xfxie (2013-08-13) | [upper3472](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3473 | [31298](https://math.mit.edu/~primegaps/tuples/admissible_3473_31298.txt) | **31290** | 8 | xfxie (2016-08-13) | [upper3473](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3475 | [31314](https://math.mit.edu/~primegaps/tuples/admissible_3475_31314.txt) | **31310** | 4 | xfxie (2016-08-13) | [upper3475](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3476 | [31326](https://math.mit.edu/~primegaps/tuples/admissible_3476_31326.txt) | **31316** | 10 | Engelsma (2013-08-14) | [upper3476](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3477 | [31334](https://math.mit.edu/~primegaps/tuples/admissible_3477_31334.txt) | **31328** | 6 | Sutherland (2013-06-27) | [upper3477](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3478 | [31346](https://math.mit.edu/~primegaps/tuples/admissible_3478_31346.txt) | **31334** | 12 | Sutherland (2013-06-27) | [upper3478](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3479 | [31352](https://math.mit.edu/~primegaps/tuples/admissible_3479_31352.txt) | **31346** | 6 | Sutherland (2013-06-27) | [upper3479](formal/LeapsInBounds/Proofs/NarrowM.lean) |
| 3480 | [31364](https://math.mit.edu/~primegaps/tuples/admissible_3480_31364.txt) | **31352** | 12 | Sutherland (2013-06-27) | [upper3480](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3481 | [31374](https://math.mit.edu/~primegaps/tuples/admissible_3481_31374.txt) | **31364** | 10 | xxie (2013-07-22) | [upper3481](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3531 | [31864](https://math.mit.edu/~primegaps/tuples/admissible_3531_31864.txt) | **31862** | 2 | Engelsma (2013-06-27) | [upper3531](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3532 | [31876](https://math.mit.edu/~primegaps/tuples/admissible_3532_31876.txt) | **31874** | 2 | Engelsma (2013-06-27) | [upper3532](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3533 | [31888](https://math.mit.edu/~primegaps/tuples/admissible_3533_31888.txt) | **31880** | 8 | Engelsma (2013-06-27) | [upper3533](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3534 | [31894](https://math.mit.edu/~primegaps/tuples/admissible_3534_31894.txt) | **31892** | 2 | Engelsma (2013-06-27) | [upper3534](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3536 | [31920](https://math.mit.edu/~primegaps/tuples/admissible_3536_31920.txt) | **31910** | 10 | Engelsma (2013-06-27) | [upper3536](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3537 | [31930](https://math.mit.edu/~primegaps/tuples/admissible_3537_31930.txt) | **31928** | 2 | Engelsma (2013-06-27) | [upper3537](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3567 | [32244](https://math.mit.edu/~primegaps/tuples/admissible_3567_32244.txt) | **32238** | 6 | Engelsma (2013-06-27) | [upper3567](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3568 | [32252](https://math.mit.edu/~primegaps/tuples/admissible_3568_32252.txt) | **32250** | 2 | Engelsma (2013-06-27) | [upper3568](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3569 | [32262](https://math.mit.edu/~primegaps/tuples/admissible_3569_32262.txt) | **32256** | 6 | Engelsma (2013-06-27) | [upper3569](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3570 | [32270](https://math.mit.edu/~primegaps/tuples/admissible_3570_32270.txt) | **32268** | 2 | Engelsma (2013-06-27) | [upper3570](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3617 | [32734](https://math.mit.edu/~primegaps/tuples/admissible_3617_32734.txt) | **32732** | 2 | Sutherland (2013-06-27) | [upper3617](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3619 | [32760](https://math.mit.edu/~primegaps/tuples/admissible_3619_32760.txt) | **32748** | 12 | Engelsma (2013-06-27) | [upper3619](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3620 | [32766](https://math.mit.edu/~primegaps/tuples/admissible_3620_32766.txt) | **32760** | 6 | Sutherland (2013-06-27) | [upper3620](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3621 | [32776](https://math.mit.edu/~primegaps/tuples/admissible_3621_32776.txt) | **32772** | 4 | Engelsma (2013-06-27) | [upper3621](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3622 | [32782](https://math.mit.edu/~primegaps/tuples/admissible_3622_32782.txt) | **32778** | 4 | Engelsma (2013-06-27) | [upper3622](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3646 | [33030](https://math.mit.edu/~primegaps/tuples/admissible_3646_33030.txt) | **33024** | 6 | Sutherland (2013-06-27) | [upper3646](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3647 | [33040](https://math.mit.edu/~primegaps/tuples/admissible_3647_33040.txt) | **33036** | 4 | Sutherland (2013-06-27) | [upper3647](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3652 | [33078](https://math.mit.edu/~primegaps/tuples/admissible_3652_33078.txt) | **33076** | 2 | Sutherland (2013-06-27) | [upper3652](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3653 | [33096](https://math.mit.edu/~primegaps/tuples/admissible_3653_33096.txt) | **33084** | 12 | Sutherland (2013-06-27) | [upper3653](formal/LeapsInBounds/Proofs/NarrowN.lean) |
| 3654 | [33106](https://math.mit.edu/~primegaps/tuples/admissible_3654_33106.txt) | **33102** | 4 | Sutherland (2013-06-27) | [upper3654](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 3655 | [33118](https://math.mit.edu/~primegaps/tuples/admissible_3655_33118.txt) | **33110** | 8 | Sutherland (2013-06-27) | [upper3655](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 3665 | [33216](https://math.mit.edu/~primegaps/tuples/admissible_3665_33216.txt) | **33204** | 12 | Engelsma (2013-06-27) | [upper3665](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 3737 | [33932](https://math.mit.edu/~primegaps/tuples/admissible_3737_33932.txt) | **33930** | 2 | Engelsma (2013-06-27) | [upper3737](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3831 | [34872](https://math.mit.edu/~primegaps/tuples/admissible_3831_34872.txt) | **34870** | 2 | Sutherland (2013-06-27) | [upper3831](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3885 | [35388](https://math.mit.edu/~primegaps/tuples/admissible_3885_35388.txt) | **35382** | 6 | Sutherland (2013-06-27) | [upper3885](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3919 | [35780](https://math.mit.edu/~primegaps/tuples/admissible_3919_35780.txt) | **35778** | 2 | Engelsma (2013-06-27) | [upper3919](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3920 | [35792](https://math.mit.edu/~primegaps/tuples/admissible_3920_35792.txt) | **35784** | 8 | Engelsma (2013-06-27) | [upper3920](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 3954 | [36158](https://math.mit.edu/~primegaps/tuples/admissible_3954_36158.txt) | **36156** | 2 | Engelsma (2013-06-27) | [upper3954](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3955 | [36168](https://math.mit.edu/~primegaps/tuples/admissible_3955_36168.txt) | **36162** | 6 | Sutherland (2013-06-27) | [upper3955](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3956 | [36180](https://math.mit.edu/~primegaps/tuples/admissible_3956_36180.txt) | **36170** | 10 | Sutherland (2013-06-27) | [upper3956](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3957 | [36190](https://math.mit.edu/~primegaps/tuples/admissible_3957_36190.txt) | **36180** | 10 | Engelsma (2013-06-27) | [upper3957](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 3971 | [36318](https://math.mit.edu/~primegaps/tuples/admissible_3971_36318.txt) | **36312** | 6 | Sutherland (2013-06-27) | [upper3971](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3972 | [36324](https://math.mit.edu/~primegaps/tuples/admissible_3972_36324.txt) | **36320** | 4 | Sutherland (2013-06-27) | [upper3972](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 3973 | [36338](https://math.mit.edu/~primegaps/tuples/admissible_3973_36338.txt) | **36330** | 8 | Sutherland (2013-06-27) | [upper3973](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 4002 | [36644](https://math.mit.edu/~primegaps/tuples/admissible_4002_36644.txt) | **36642** | 2 | Sutherland (2013-06-28) | [upper4002](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4003 | [36652](https://math.mit.edu/~primegaps/tuples/admissible_4003_36652.txt) | **36648** | 4 | xfxie (2013-06-29) | [upper4003](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4004 | [36660](https://math.mit.edu/~primegaps/tuples/admissible_4004_36660.txt) | **36656** | 4 | xfxie (2013-06-29) | [upper4004](formal/LeapsInBounds/Proofs/NarrowT.lean) |
| 4006 | [36672](https://math.mit.edu/~primegaps/tuples/admissible_4006_36672.txt) | **36670** | 2 | Sutherland (2013-07-02) | [upper4006](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4007 | [36682](https://math.mit.edu/~primegaps/tuples/admissible_4007_36682.txt) | **36676** | 6 | xfxie (2013-06-29) | [upper4007](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4008 | [36694](https://math.mit.edu/~primegaps/tuples/admissible_4008_36694.txt) | **36682** | 12 | xfxie (2013-06-29) | [upper4008](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4026 | [36866](https://math.mit.edu/~primegaps/tuples/admissible_4026_36866.txt) | **36860** | 6 | xfxie (2013-06-29) | [upper4026](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4029 | [36888](https://math.mit.edu/~primegaps/tuples/admissible_4029_36888.txt) | **36882** | 6 | xfxie (2013-06-29) | [upper4029](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4030 | [36898](https://math.mit.edu/~primegaps/tuples/admissible_4030_36898.txt) | **36890** | 8 | xfxie (2013-06-29) | [upper4030](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4031 | [36916](https://math.mit.edu/~primegaps/tuples/admissible_4031_36916.txt) | **36900** | 16 | Sutherland (2013-06-27) | [upper4031](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4032 | [36928](https://math.mit.edu/~primegaps/tuples/admissible_4032_36928.txt) | **36916** | 12 | Sutherland (2013-06-27) | [upper4032](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4033 | [36936](https://math.mit.edu/~primegaps/tuples/admissible_4033_36936.txt) | **36928** | 8 | xfxie (2013-08-11) | [upper4033](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4037 | [36986](https://math.mit.edu/~primegaps/tuples/admissible_4037_36986.txt) | **36984** | 2 | Sutherland (2013-06-29) | [upper4037](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4038 | [36994](https://math.mit.edu/~primegaps/tuples/admissible_4038_36994.txt) | **36990** | 4 | xfxie (2013-06-29) | [upper4038](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4041 | [37028](https://math.mit.edu/~primegaps/tuples/admissible_4041_37028.txt) | **37022** | 6 | xfxie (2013-06-29) | [upper4041](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4076 | [37374](https://math.mit.edu/~primegaps/tuples/admissible_4076_37374.txt) | **37364** | 10 | Engelsma (2013-06-27) | [upper4076](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4077 | [37386](https://math.mit.edu/~primegaps/tuples/admissible_4077_37386.txt) | **37374** | 12 | Sutherland (2013-07-13) | [upper4077](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4078 | [37394](https://math.mit.edu/~primegaps/tuples/admissible_4078_37394.txt) | **37388** | 6 | Engelsma (2013-06-27) | [upper4078](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4079 | [37402](https://math.mit.edu/~primegaps/tuples/admissible_4079_37402.txt) | **37394** | 8 | xfxie (2013-07-14) | [upper4079](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4088 | [37492](https://math.mit.edu/~primegaps/tuples/admissible_4088_37492.txt) | **37490** | 2 | Engelsma (2013-07-14) | [upper4088](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4089 | [37510](https://math.mit.edu/~primegaps/tuples/admissible_4089_37510.txt) | **37508** | 2 | Sutherland (2013-07-14) | [upper4089](formal/LeapsInBounds/Proofs/NarrowO.lean) |
| 4090 | [37516](https://math.mit.edu/~primegaps/tuples/admissible_4090_37516.txt) | **37512** | 4 | Sutherland (2013-07-14) | [upper4090](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4091 | [37528](https://math.mit.edu/~primegaps/tuples/admissible_4091_37528.txt) | **37520** | 8 | Sutherland (2013-06-27) | [upper4091](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4092 | [37536](https://math.mit.edu/~primegaps/tuples/admissible_4092_37536.txt) | **37524** | 12 | Sutherland (2013-06-27) | [upper4092](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4093 | [37550](https://math.mit.edu/~primegaps/tuples/admissible_4093_37550.txt) | **37542** | 8 | Engelsma (2013-06-27) | [upper4093](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4094 | [37554](https://math.mit.edu/~primegaps/tuples/admissible_4094_37554.txt) | **37548** | 6 | Engelsma (2013-06-27) | [upper4094](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4106 | [37670](https://math.mit.edu/~primegaps/tuples/admissible_4106_37670.txt) | **37668** | 2 | Sutherland (2013-06-29) | [upper4106](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4107 | [37680](https://math.mit.edu/~primegaps/tuples/admissible_4107_37680.txt) | **37674** | 6 | xfxie (2016-08-13) | [upper4107](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4112 | [37726](https://math.mit.edu/~primegaps/tuples/admissible_4112_37726.txt) | **37724** | 2 | Sutherland (2013-06-29) | [upper4112](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4127 | [37878](https://math.mit.edu/~primegaps/tuples/admissible_4127_37878.txt) | **37876** | 2 | Sutherland (2013-06-29) | [upper4127](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4134 | [37950](https://math.mit.edu/~primegaps/tuples/admissible_4134_37950.txt) | **37942** | 8 | Engelsma (2013-06-27) | [upper4134](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4135 | [37964](https://math.mit.edu/~primegaps/tuples/admissible_4135_37964.txt) | **37962** | 2 | Engelsma (2013-06-27) | [upper4135](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4136 | [37974](https://math.mit.edu/~primegaps/tuples/admissible_4136_37974.txt) | **37970** | 4 | Engelsma (2013-06-27) | [upper4136](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4137 | [37982](https://math.mit.edu/~primegaps/tuples/admissible_4137_37982.txt) | **37980** | 2 | Engelsma (2013-06-27) | [upper4137](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4138 | [37996](https://math.mit.edu/~primegaps/tuples/admissible_4138_37996.txt) | **37982** | 14 | xfxie (2013-06-29) | [upper4138](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4139 | [38006](https://math.mit.edu/~primegaps/tuples/admissible_4139_38006.txt) | **38004** | 2 | xfxie (2013-06-30) | [upper4139](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4153 | [38162](https://math.mit.edu/~primegaps/tuples/admissible_4153_38162.txt) | **38160** | 2 | Engelsma (2013-07-15) | [upper4153](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4154 | [38184](https://math.mit.edu/~primegaps/tuples/admissible_4154_38184.txt) | **38176** | 8 | Sutherland (2013-06-27) | [upper4154](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4155 | [38196](https://math.mit.edu/~primegaps/tuples/admissible_4155_38196.txt) | **38190** | 6 | Sutherland (2013-06-27) | [upper4155](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4160 | [38236](https://math.mit.edu/~primegaps/tuples/admissible_4160_38236.txt) | **38234** | 2 | Sutherland (2013-07-06) | [upper4160](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4161 | [38250](https://math.mit.edu/~primegaps/tuples/admissible_4161_38250.txt) | **38244** | 6 | Sutherland (2013-07-06) | [upper4161](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4162 | [38264](https://math.mit.edu/~primegaps/tuples/admissible_4162_38264.txt) | **38256** | 8 | Sutherland (2013-07-06) | [upper4162](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4163 | [38272](https://math.mit.edu/~primegaps/tuples/admissible_4163_38272.txt) | **38266** | 6 | Sutherland (2013-07-06) | [upper4163](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4165 | [38304](https://math.mit.edu/~primegaps/tuples/admissible_4165_38304.txt) | **38288** | 16 | Sutherland (2013-07-06) | [upper4165](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4166 | [38318](https://math.mit.edu/~primegaps/tuples/admissible_4166_38318.txt) | **38304** | 14 | Sutherland (2013-07-06) | [upper4166](formal/LeapsInBounds/Proofs/NarrowP.lean) |
| 4167 | [38324](https://math.mit.edu/~primegaps/tuples/admissible_4167_38324.txt) | **38318** | 6 | xfxie (2016-08-13) | [upper4167](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4170 | [38344](https://math.mit.edu/~primegaps/tuples/admissible_4170_38344.txt) | **38342** | 2 | xfxie (2016-08-13) | [upper4170](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4171 | [38358](https://math.mit.edu/~primegaps/tuples/admissible_4171_38358.txt) | **38352** | 6 | xfxie (2016-08-13) | [upper4171](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4172 | [38372](https://math.mit.edu/~primegaps/tuples/admissible_4172_38372.txt) | **38366** | 6 | xfxie (2013-06-29) | [upper4172](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4176 | [38414](https://math.mit.edu/~primegaps/tuples/admissible_4176_38414.txt) | **38400** | 14 | Sutherland (2013-06-27) | [upper4176](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4177 | [38418](https://math.mit.edu/~primegaps/tuples/admissible_4177_38418.txt) | **38414** | 4 | Sutherland (2013-06-27) | [upper4177](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4178 | [38430](https://math.mit.edu/~primegaps/tuples/admissible_4178_38430.txt) | **38418** | 12 | Sutherland (2013-06-27) | [upper4178](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4179 | [38438](https://math.mit.edu/~primegaps/tuples/admissible_4179_38438.txt) | **38430** | 8 | Sutherland (2013-06-27) | [upper4179](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4180 | [38448](https://math.mit.edu/~primegaps/tuples/admissible_4180_38448.txt) | **38444** | 4 | Sutherland (2013-06-27) | [upper4180](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4188 | [38530](https://math.mit.edu/~primegaps/tuples/admissible_4188_38530.txt) | **38528** | 2 | Sutherland (2013-06-27) | [upper4188](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4189 | [38536](https://math.mit.edu/~primegaps/tuples/admissible_4189_38536.txt) | **38534** | 2 | xfxie (2013-06-30) | [upper4189](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4191 | [38554](https://math.mit.edu/~primegaps/tuples/admissible_4191_38554.txt) | **38550** | 4 | xfxie (2013-07-01) | [upper4191](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4192 | [38568](https://math.mit.edu/~primegaps/tuples/admissible_4192_38568.txt) | **38558** | 10 | Sutherland (2013-06-27) | [upper4192](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4193 | [38574](https://math.mit.edu/~primegaps/tuples/admissible_4193_38574.txt) | **38570** | 4 | Sutherland (2013-06-27) | [upper4193](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4194 | [38584](https://math.mit.edu/~primegaps/tuples/admissible_4194_38584.txt) | **38580** | 4 | Sutherland (2013-06-27) | [upper4194](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4260 | [39262](https://math.mit.edu/~primegaps/tuples/admissible_4260_39262.txt) | **39260** | 2 | Sutherland (2013-06-27) | [upper4260](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4280 | [39468](https://math.mit.edu/~primegaps/tuples/admissible_4280_39468.txt) | **39466** | 2 | Sutherland (2013-06-27) | [upper4280](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4432 | [40984](https://math.mit.edu/~primegaps/tuples/admissible_4432_40984.txt) | **40976** | 8 | Sutherland (2013-06-27) | [upper4432](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4433 | [40992](https://math.mit.edu/~primegaps/tuples/admissible_4433_40992.txt) | **40986** | 6 | Sutherland (2013-06-27) | [upper4433](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4434 | [41000](https://math.mit.edu/~primegaps/tuples/admissible_4434_41000.txt) | **40998** | 2 | Sutherland (2013-06-27) | [upper4434](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4435 | [41010](https://math.mit.edu/~primegaps/tuples/admissible_4435_41010.txt) | **41004** | 6 | Sutherland (2013-06-27) | [upper4435](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4436 | [41024](https://math.mit.edu/~primegaps/tuples/admissible_4436_41024.txt) | **41010** | 14 | Sutherland (2013-06-27) | [upper4436](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4558 | [42254](https://math.mit.edu/~primegaps/tuples/admissible_4558_42254.txt) | **42248** | 6 | Sutherland (2013-06-27) | [upper4558](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4559 | [42264](https://math.mit.edu/~primegaps/tuples/admissible_4559_42264.txt) | **42258** | 6 | Sutherland (2013-06-27) | [upper4559](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4560 | [42270](https://math.mit.edu/~primegaps/tuples/admissible_4560_42270.txt) | **42268** | 2 | Sutherland (2013-06-27) | [upper4560](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4561 | [42282](https://math.mit.edu/~primegaps/tuples/admissible_4561_42282.txt) | **42278** | 4 | Sutherland (2013-06-27) | [upper4561](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4562 | [42290](https://math.mit.edu/~primegaps/tuples/admissible_4562_42290.txt) | **42282** | 8 | Sutherland (2013-06-27) | [upper4562](formal/LeapsInBounds/Proofs/NarrowQ.lean) |
| 4563 | [42300](https://math.mit.edu/~primegaps/tuples/admissible_4563_42300.txt) | **42292** | 8 | Sutherland (2013-06-27) | [upper4563](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4565 | [42320](https://math.mit.edu/~primegaps/tuples/admissible_4565_42320.txt) | **42312** | 8 | Sutherland (2013-06-27) | [upper4565](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4566 | [42324](https://math.mit.edu/~primegaps/tuples/admissible_4566_42324.txt) | **42322** | 2 | Sutherland (2013-06-27) | [upper4566](formal/LeapsInBounds/Proofs/NarrowR.lean) |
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
| 4641 | [43158](https://math.mit.edu/~primegaps/tuples/admissible_4641_43158.txt) | **43152** | 6 | Sutherland (2013-07-29) | [upper4641](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4642 | [43166](https://math.mit.edu/~primegaps/tuples/admissible_4642_43166.txt) | **43160** | 6 | Sutherland (2013-07-29) | [upper4642](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4643 | [43172](https://math.mit.edu/~primegaps/tuples/admissible_4643_43172.txt) | **43170** | 2 | Sutherland (2013-07-29) | [upper4643](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4649 | [43232](https://math.mit.edu/~primegaps/tuples/admissible_4649_43232.txt) | **43228** | 4 | xfxie (2013-06-30) | [upper4649](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4650 | [43242](https://math.mit.edu/~primegaps/tuples/admissible_4650_43242.txt) | **43236** | 6 | xfxie (2013-07-01) | [upper4650](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4651 | [43260](https://math.mit.edu/~primegaps/tuples/admissible_4651_43260.txt) | **43246** | 14 | Sutherland (2013-06-27) | [upper4651](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4652 | [43264](https://math.mit.edu/~primegaps/tuples/admissible_4652_43264.txt) | **43260** | 4 | Sutherland (2013-07-08) | [upper4652](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4653 | [43272](https://math.mit.edu/~primegaps/tuples/admissible_4653_43272.txt) | **43264** | 8 | Sutherland (2013-07-08) | [upper4653](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4654 | [43280](https://math.mit.edu/~primegaps/tuples/admissible_4654_43280.txt) | **43272** | 8 | Sutherland (2013-07-08) | [upper4654](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4655 | [43290](https://math.mit.edu/~primegaps/tuples/admissible_4655_43290.txt) | **43280** | 10 | Sutherland (2013-07-08) | [upper4655](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4656 | [43306](https://math.mit.edu/~primegaps/tuples/admissible_4656_43306.txt) | **43290** | 16 | Sutherland (2013-07-08) | [upper4656](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4657 | [43320](https://math.mit.edu/~primegaps/tuples/admissible_4657_43320.txt) | **43306** | 14 | Sutherland (2013-07-08) | [upper4657](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4658 | [43328](https://math.mit.edu/~primegaps/tuples/admissible_4658_43328.txt) | **43320** | 8 | Sutherland (2013-07-08) | [upper4658](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4659 | [43344](https://math.mit.edu/~primegaps/tuples/admissible_4659_43344.txt) | **43328** | 16 | Sutherland (2013-07-08) | [upper4659](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4660 | [43352](https://math.mit.edu/~primegaps/tuples/admissible_4660_43352.txt) | **43344** | 8 | xfxie (2013-06-29) | [upper4660](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4674 | [43494](https://math.mit.edu/~primegaps/tuples/admissible_4674_43494.txt) | **43490** | 4 | Sutherland (2013-06-27) | [upper4674](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4675 | [43500](https://math.mit.edu/~primegaps/tuples/admissible_4675_43500.txt) | **43496** | 4 | Sutherland (2013-06-29) | [upper4675](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4676 | [43510](https://math.mit.edu/~primegaps/tuples/admissible_4676_43510.txt) | **43508** | 2 | Sutherland (2013-06-27) | [upper4676](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4838 | [45144](https://math.mit.edu/~primegaps/tuples/admissible_4838_45144.txt) | **45138** | 6 | Sutherland (2013-06-27) | [upper4838](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4839 | [45148](https://math.mit.edu/~primegaps/tuples/admissible_4839_45148.txt) | **45144** | 4 | Sutherland (2013-06-27) | [upper4839](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4857 | [45340](https://math.mit.edu/~primegaps/tuples/admissible_4857_45340.txt) | **45336** | 4 | Engelsma (2013-08-18) | [upper4857](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4858 | [45350](https://math.mit.edu/~primegaps/tuples/admissible_4858_45350.txt) | **45344** | 6 | xfxie (2013-07-22) | [upper4858](formal/LeapsInBounds/Proofs/NarrowU.lean) |
| 4861 | [45376](https://math.mit.edu/~primegaps/tuples/admissible_4861_45376.txt) | **45372** | 4 | xfxie (2016-08-13) | [upper4861](formal/LeapsInBounds/Proofs/NarrowV.lean) |
| 4868 | [45458](https://math.mit.edu/~primegaps/tuples/admissible_4868_45458.txt) | **45450** | 8 | Sutherland (2013-06-29) | [upper4868](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4869 | [45468](https://math.mit.edu/~primegaps/tuples/admissible_4869_45468.txt) | **45464** | 4 | Sutherland (2013-06-29) | [upper4869](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4870 | [45478](https://math.mit.edu/~primegaps/tuples/admissible_4870_45478.txt) | **45472** | 6 | Engelsma (2016-08-27) | [upper4870](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4871 | [45486](https://math.mit.edu/~primegaps/tuples/admissible_4871_45486.txt) | **45480** | 6 | Sutherland (2013-06-27) | [upper4871](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4872 | [45490](https://math.mit.edu/~primegaps/tuples/admissible_4872_45490.txt) | **45486** | 4 | xfxie (2013-06-29) | [upper4872](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4873 | [45496](https://math.mit.edu/~primegaps/tuples/admissible_4873_45496.txt) | **45490** | 6 | xfxie (2013-06-29) | [upper4873](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4874 | [45502](https://math.mit.edu/~primegaps/tuples/admissible_4874_45502.txt) | **45496** | 6 | Sutherland (2013-06-29) | [upper4874](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4875 | [45516](https://math.mit.edu/~primegaps/tuples/admissible_4875_45516.txt) | **45502** | 14 | Sutherland (2013-06-29) | [upper4875](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4876 | [45522](https://math.mit.edu/~primegaps/tuples/admissible_4876_45522.txt) | **45516** | 6 | Sutherland (2013-06-29) | [upper4876](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4877 | [45536](https://math.mit.edu/~primegaps/tuples/admissible_4877_45536.txt) | **45534** | 2 | Sutherland (2013-06-29) | [upper4877](formal/LeapsInBounds/Proofs/NarrowJ.lean) |
| 4954 | [46312](https://math.mit.edu/~primegaps/tuples/admissible_4954_46312.txt) | **46304** | 8 | xfxie (2013-06-29) | [upper4954](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4955 | [46320](https://math.mit.edu/~primegaps/tuples/admissible_4955_46320.txt) | **46314** | 6 | Sutherland (2013-06-29) | [upper4955](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4956 | [46336](https://math.mit.edu/~primegaps/tuples/admissible_4956_46336.txt) | **46328** | 8 | xfxie (2016-08-13) | [upper4956](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4957 | [46354](https://math.mit.edu/~primegaps/tuples/admissible_4957_46354.txt) | **46338** | 16 | xfxie (2016-08-13) | [upper4957](formal/LeapsInBounds/Proofs/NarrowR.lean) |
| 4958 | [46366](https://math.mit.edu/~primegaps/tuples/admissible_4958_46366.txt) | **46364** | 2 | Sutherland (2013-06-29) | [upper4958](formal/LeapsInBounds/Proofs/NarrowR.lean) |

## Check with Python

From the repository root, using Python 3.9 or later with no extra packages,
verify all the tuples and compare the coordinates with the Lean proof inputs.

```sh
python verify_narrow.py --lean
python verify_narrow.py --show 3426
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
for mod in NarrowCertificate NarrowA NarrowB NarrowC NarrowD NarrowE NarrowF NarrowG NarrowH NarrowI NarrowJ NarrowK NarrowL NarrowM NarrowN NarrowO NarrowP NarrowQ NarrowR NarrowS NarrowT NarrowU NarrowV
do
  lake env lean --tstack=65536 -j1 -o ".lake/build/lib/lean/$p/$mod.olean" "$p/$mod.lean" || exit 1
done
lake env lean --tstack=65536 -j1 --run ../scripts/check_lean.lean ../replay-narrow.json
```

## Search method

We worked at half scale, sieving translated intervals by small primes,
then searching for a missing class for every remaining prime. A tabu search
changes one class at a time, tracking the sites it rules out and those it
releases. Some runs fix the endpoints. Others leave them free.
In later runs we combined missing classes from two good sieves, then
searched nearby choices again. Doubling the survivors enforces the parity condition. We examined contiguous subtuples and translated
their first positions to zero to find further improvements.

The search is heuristic. Its output is checked independently, so reproducing
the search is unnecessary for verification.
