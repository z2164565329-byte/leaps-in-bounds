# Narrower admissible tuples at 114 sizes

**[z2164565329-byte](https://github.com/z2164565329-byte) with OpenAI Codex · 28 December 2026 UTC**

We give 114 explicit constructions of smaller diameter than the corresponding
entries in [Andrew Sutherland's MIT table](https://math.mit.edu/~primegaps/).
For example, **4,031 different integers fit in [0, 36,900]** while missing at least
one residue class modulo every prime. The table lists 36,916 for this size.
Each bound below is a separate Lean 4 theorem, checked without extra axioms.

[Data 1](narrow-tuples.txt) · [Data 2](narrow-tuples-2.txt) · [Data 3](narrow-tuples-3.txt) · [Data 4](narrow-tuples-4.txt) · [Data 5](narrow-tuples-5.txt) · [Python checker](verify_narrow.py) · [Lean proof of the verification rule](formal/LeapsInBounds/Proofs/NarrowCertificate.lean)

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
| 1974 | [16742](https://math.mit.edu/~primegaps/tuples/admissible_1974_16742.txt) | **16740** | 2 | Engelsma (2013-06-27) | [upper1974](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2015 | [17114](https://math.mit.edu/~primegaps/tuples/admissible_2015_17114.txt) | **17112** | 2 | Engelsma (2013-06-27) | [upper2015](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2016 | [17120](https://math.mit.edu/~primegaps/tuples/admissible_2016_17120.txt) | **17118** | 2 | xfxie (2013-06-29) | [upper2016](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2017 | [17130](https://math.mit.edu/~primegaps/tuples/admissible_2017_17130.txt) | **17128** | 2 | Engelsma (2013-06-27) | [upper2017](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2404 | [20852](https://math.mit.edu/~primegaps/tuples/admissible_2404_20852.txt) | **20850** | 2 | Sutherland (2013-06-28) | [upper2404](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2526 | [22042](https://math.mit.edu/~primegaps/tuples/admissible_2526_22042.txt) | **22040** | 2 | Sutherland (2013-06-27) | [upper2526](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2527 | [22054](https://math.mit.edu/~primegaps/tuples/admissible_2527_22054.txt) | **22050** | 4 | Sutherland (2013-06-27) | [upper2527](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2528 | [22070](https://math.mit.edu/~primegaps/tuples/admissible_2528_22070.txt) | **22064** | 6 | Sutherland (2013-06-27) | [upper2528](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2529 | [22078](https://math.mit.edu/~primegaps/tuples/admissible_2529_22078.txt) | **22074** | 4 | Sutherland (2013-06-27) | [upper2529](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2530 | [22088](https://math.mit.edu/~primegaps/tuples/admissible_2530_22088.txt) | **22080** | 8 | Sutherland (2013-06-27) | [upper2530](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2531 | [22098](https://math.mit.edu/~primegaps/tuples/admissible_2531_22098.txt) | **22096** | 2 | Sutherland (2013-06-27) | [upper2531](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2603 | [22782](https://math.mit.edu/~primegaps/tuples/admissible_2603_22782.txt) | **22780** | 2 | Engelsma (2013-06-27) | [upper2603](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2850 | [25156](https://math.mit.edu/~primegaps/tuples/admissible_2850_25156.txt) | **25154** | 2 | Sutherland (2013-06-27) | [upper2850](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2934 | [25970](https://math.mit.edu/~primegaps/tuples/admissible_2934_25970.txt) | **25962** | 8 | xfxie (2013-07-04) | [upper2934](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2935 | [25980](https://math.mit.edu/~primegaps/tuples/admissible_2935_25980.txt) | **25978** | 2 | xfxie (2013-07-04) | [upper2935](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 2940 | [26030](https://math.mit.edu/~primegaps/tuples/admissible_2940_26030.txt) | **26028** | 2 | Sutherland (2013-07-01) | [upper2940](formal/LeapsInBounds/Proofs/NarrowE.lean) |
| 2969 | [26314](https://math.mit.edu/~primegaps/tuples/admissible_2969_26314.txt) | **26312** | 2 | Sutherland (2013-06-27) | [upper2969](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3059 | [27232](https://math.mit.edu/~primegaps/tuples/admissible_3059_27232.txt) | **27230** | 2 | Engelsma (2013-06-27) | [upper3059](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3218 | [28742](https://math.mit.edu/~primegaps/tuples/admissible_3218_28742.txt) | **28740** | 2 | Sutherland (2013-06-27) | [upper3218](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3319 | [29732](https://math.mit.edu/~primegaps/tuples/admissible_3319_29732.txt) | **29730** | 2 | Engelsma (2013-12-14) | [upper3319](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3360 | [30138](https://math.mit.edu/~primegaps/tuples/admissible_3360_30138.txt) | **30136** | 2 | Sutherland (2013-06-27) | [upper3360](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3368 | [30226](https://math.mit.edu/~primegaps/tuples/admissible_3368_30226.txt) | **30224** | 2 | xfxie (2016-08-13) | [upper3368](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3369 | [30240](https://math.mit.edu/~primegaps/tuples/admissible_3369_30240.txt) | **30236** | 4 | Sutherland (2013-06-27) | [upper3369](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3370 | [30252](https://math.mit.edu/~primegaps/tuples/admissible_3370_30252.txt) | **30246** | 6 | xfxie (2013-08-18) | [upper3370](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3371 | [30264](https://math.mit.edu/~primegaps/tuples/admissible_3371_30264.txt) | **30262** | 2 | Sutherland (2013-08-03) | [upper3371](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3420 | [30750](https://math.mit.edu/~primegaps/tuples/admissible_3420_30750.txt) | **30748** | 2 | Sutherland (2013-06-29) | [upper3420](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3426 | [30810](https://math.mit.edu/~primegaps/tuples/admissible_3426_30810.txt) | **30808** | 2 | xfxie (2013-06-29) | [upper3426](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3428 | [30822](https://math.mit.edu/~primegaps/tuples/admissible_3428_30822.txt) | **30820** | 2 | xfxie (2013-06-29) | [upper3428](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3431 | [30846](https://math.mit.edu/~primegaps/tuples/admissible_3431_30846.txt) | **30844** | 2 | Sutherland (2013-06-29) | [upper3431](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3458 | [31148](https://math.mit.edu/~primegaps/tuples/admissible_3458_31148.txt) | **31146** | 2 | Engelsma (2013-06-27) | [upper3458](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3459 | [31162](https://math.mit.edu/~primegaps/tuples/admissible_3459_31162.txt) | **31160** | 2 | Sutherland (2013-06-27) | [upper3459](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3460 | [31172](https://math.mit.edu/~primegaps/tuples/admissible_3460_31172.txt) | **31170** | 2 | Engelsma (2013-06-27) | [upper3460](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3461 | [31180](https://math.mit.edu/~primegaps/tuples/admissible_3461_31180.txt) | **31178** | 2 | Sutherland (2013-07-02) | [upper3461](formal/LeapsInBounds/Proofs/NarrowF.lean) |
| 3472 | [31286](https://math.mit.edu/~primegaps/tuples/admissible_3472_31286.txt) | **31284** | 2 | xfxie (2013-08-13) | [upper3472](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 3477 | [31334](https://math.mit.edu/~primegaps/tuples/admissible_3477_31334.txt) | **31332** | 2 | Sutherland (2013-06-27) | [upper3477](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3531 | [31864](https://math.mit.edu/~primegaps/tuples/admissible_3531_31864.txt) | **31862** | 2 | Engelsma (2013-06-27) | [upper3531](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3567 | [32244](https://math.mit.edu/~primegaps/tuples/admissible_3567_32244.txt) | **32238** | 6 | Engelsma (2013-06-27) | [upper3567](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3568 | [32252](https://math.mit.edu/~primegaps/tuples/admissible_3568_32252.txt) | **32250** | 2 | Engelsma (2013-06-27) | [upper3568](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3569 | [32262](https://math.mit.edu/~primegaps/tuples/admissible_3569_32262.txt) | **32256** | 6 | Engelsma (2013-06-27) | [upper3569](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3570 | [32270](https://math.mit.edu/~primegaps/tuples/admissible_3570_32270.txt) | **32268** | 2 | Engelsma (2013-06-27) | [upper3570](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3617 | [32734](https://math.mit.edu/~primegaps/tuples/admissible_3617_32734.txt) | **32732** | 2 | Sutherland (2013-06-27) | [upper3617](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3737 | [33932](https://math.mit.edu/~primegaps/tuples/admissible_3737_33932.txt) | **33930** | 2 | Engelsma (2013-06-27) | [upper3737](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3831 | [34872](https://math.mit.edu/~primegaps/tuples/admissible_3831_34872.txt) | **34870** | 2 | Sutherland (2013-06-27) | [upper3831](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3919 | [35780](https://math.mit.edu/~primegaps/tuples/admissible_3919_35780.txt) | **35778** | 2 | Engelsma (2013-06-27) | [upper3919](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 3954 | [36158](https://math.mit.edu/~primegaps/tuples/admissible_3954_36158.txt) | **36156** | 2 | Engelsma (2013-06-27) | [upper3954](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3955 | [36168](https://math.mit.edu/~primegaps/tuples/admissible_3955_36168.txt) | **36166** | 2 | Sutherland (2013-06-27) | [upper3955](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 3956 | [36180](https://math.mit.edu/~primegaps/tuples/admissible_3956_36180.txt) | **36178** | 2 | Sutherland (2013-06-27) | [upper3956](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4002 | [36644](https://math.mit.edu/~primegaps/tuples/admissible_4002_36644.txt) | **36642** | 2 | Sutherland (2013-06-28) | [upper4002](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4003 | [36652](https://math.mit.edu/~primegaps/tuples/admissible_4003_36652.txt) | **36650** | 2 | xfxie (2013-06-29) | [upper4003](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4006 | [36672](https://math.mit.edu/~primegaps/tuples/admissible_4006_36672.txt) | **36670** | 2 | Sutherland (2013-07-02) | [upper4006](formal/LeapsInBounds/Proofs/NarrowB.lean) |
| 4026 | [36866](https://math.mit.edu/~primegaps/tuples/admissible_4026_36866.txt) | **36860** | 6 | xfxie (2013-06-29) | [upper4026](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4029 | [36888](https://math.mit.edu/~primegaps/tuples/admissible_4029_36888.txt) | **36882** | 6 | xfxie (2013-06-29) | [upper4029](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4030 | [36898](https://math.mit.edu/~primegaps/tuples/admissible_4030_36898.txt) | **36890** | 8 | xfxie (2013-06-29) | [upper4030](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4031 | [36916](https://math.mit.edu/~primegaps/tuples/admissible_4031_36916.txt) | **36900** | 16 | Sutherland (2013-06-27) | [upper4031](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4032 | [36928](https://math.mit.edu/~primegaps/tuples/admissible_4032_36928.txt) | **36916** | 12 | Sutherland (2013-06-27) | [upper4032](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4033 | [36936](https://math.mit.edu/~primegaps/tuples/admissible_4033_36936.txt) | **36934** | 2 | xfxie (2013-08-11) | [upper4033](formal/LeapsInBounds/Proofs/NarrowA.lean) |
| 4076 | [37374](https://math.mit.edu/~primegaps/tuples/admissible_4076_37374.txt) | **37372** | 2 | Engelsma (2013-06-27) | [upper4076](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4077 | [37386](https://math.mit.edu/~primegaps/tuples/admissible_4077_37386.txt) | **37382** | 4 | Sutherland (2013-07-13) | [upper4077](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4078 | [37394](https://math.mit.edu/~primegaps/tuples/admissible_4078_37394.txt) | **37392** | 2 | Engelsma (2013-06-27) | [upper4078](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4088 | [37492](https://math.mit.edu/~primegaps/tuples/admissible_4088_37492.txt) | **37490** | 2 | Engelsma (2013-07-14) | [upper4088](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4091 | [37528](https://math.mit.edu/~primegaps/tuples/admissible_4091_37528.txt) | **37524** | 4 | Sutherland (2013-06-27) | [upper4091](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4093 | [37550](https://math.mit.edu/~primegaps/tuples/admissible_4093_37550.txt) | **37548** | 2 | Engelsma (2013-06-27) | [upper4093](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4112 | [37726](https://math.mit.edu/~primegaps/tuples/admissible_4112_37726.txt) | **37724** | 2 | Sutherland (2013-06-29) | [upper4112](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4127 | [37878](https://math.mit.edu/~primegaps/tuples/admissible_4127_37878.txt) | **37876** | 2 | Sutherland (2013-06-29) | [upper4127](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4135 | [37964](https://math.mit.edu/~primegaps/tuples/admissible_4135_37964.txt) | **37962** | 2 | Engelsma (2013-06-27) | [upper4135](formal/LeapsInBounds/Proofs/NarrowG.lean) |
| 4137 | [37982](https://math.mit.edu/~primegaps/tuples/admissible_4137_37982.txt) | **37980** | 2 | Engelsma (2013-06-27) | [upper4137](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4160 | [38236](https://math.mit.edu/~primegaps/tuples/admissible_4160_38236.txt) | **38234** | 2 | Sutherland (2013-07-06) | [upper4160](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4161 | [38250](https://math.mit.edu/~primegaps/tuples/admissible_4161_38250.txt) | **38248** | 2 | Sutherland (2013-07-06) | [upper4161](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4162 | [38264](https://math.mit.edu/~primegaps/tuples/admissible_4162_38264.txt) | **38262** | 2 | Sutherland (2013-07-06) | [upper4162](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4176 | [38414](https://math.mit.edu/~primegaps/tuples/admissible_4176_38414.txt) | **38412** | 2 | Sutherland (2013-06-27) | [upper4176](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4188 | [38530](https://math.mit.edu/~primegaps/tuples/admissible_4188_38530.txt) | **38528** | 2 | Sutherland (2013-06-27) | [upper4188](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4189 | [38536](https://math.mit.edu/~primegaps/tuples/admissible_4189_38536.txt) | **38534** | 2 | xfxie (2013-06-30) | [upper4189](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4191 | [38554](https://math.mit.edu/~primegaps/tuples/admissible_4191_38554.txt) | **38550** | 4 | xfxie (2013-07-01) | [upper4191](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4192 | [38568](https://math.mit.edu/~primegaps/tuples/admissible_4192_38568.txt) | **38558** | 10 | Sutherland (2013-06-27) | [upper4192](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4193 | [38574](https://math.mit.edu/~primegaps/tuples/admissible_4193_38574.txt) | **38570** | 4 | Sutherland (2013-06-27) | [upper4193](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4194 | [38584](https://math.mit.edu/~primegaps/tuples/admissible_4194_38584.txt) | **38582** | 2 | Sutherland (2013-06-27) | [upper4194](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4280 | [39468](https://math.mit.edu/~primegaps/tuples/admissible_4280_39468.txt) | **39466** | 2 | Sutherland (2013-06-27) | [upper4280](formal/LeapsInBounds/Proofs/NarrowC.lean) |
| 4558 | [42254](https://math.mit.edu/~primegaps/tuples/admissible_4558_42254.txt) | **42248** | 6 | Sutherland (2013-06-27) | [upper4558](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4559 | [42264](https://math.mit.edu/~primegaps/tuples/admissible_4559_42264.txt) | **42258** | 6 | Sutherland (2013-06-27) | [upper4559](formal/LeapsInBounds/Proofs/NarrowH.lean) |
| 4560 | [42270](https://math.mit.edu/~primegaps/tuples/admissible_4560_42270.txt) | **42268** | 2 | Sutherland (2013-06-27) | [upper4560](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4561 | [42282](https://math.mit.edu/~primegaps/tuples/admissible_4561_42282.txt) | **42280** | 2 | Sutherland (2013-06-27) | [upper4561](formal/LeapsInBounds/Proofs/NarrowI.lean) |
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
| 4649 | [43232](https://math.mit.edu/~primegaps/tuples/admissible_4649_43232.txt) | **43228** | 4 | xfxie (2013-06-30) | [upper4649](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4650 | [43242](https://math.mit.edu/~primegaps/tuples/admissible_4650_43242.txt) | **43236** | 6 | xfxie (2013-07-01) | [upper4650](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4651 | [43260](https://math.mit.edu/~primegaps/tuples/admissible_4651_43260.txt) | **43246** | 14 | Sutherland (2013-06-27) | [upper4651](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4652 | [43264](https://math.mit.edu/~primegaps/tuples/admissible_4652_43264.txt) | **43260** | 4 | Sutherland (2013-07-08) | [upper4652](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4653 | [43272](https://math.mit.edu/~primegaps/tuples/admissible_4653_43272.txt) | **43268** | 4 | Sutherland (2013-07-08) | [upper4653](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4654 | [43280](https://math.mit.edu/~primegaps/tuples/admissible_4654_43280.txt) | **43278** | 2 | Sutherland (2013-07-08) | [upper4654](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4660 | [43352](https://math.mit.edu/~primegaps/tuples/admissible_4660_43352.txt) | **43350** | 2 | xfxie (2013-06-29) | [upper4660](formal/LeapsInBounds/Proofs/NarrowD.lean) |
| 4674 | [43494](https://math.mit.edu/~primegaps/tuples/admissible_4674_43494.txt) | **43490** | 4 | Sutherland (2013-06-27) | [upper4674](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4675 | [43500](https://math.mit.edu/~primegaps/tuples/admissible_4675_43500.txt) | **43496** | 4 | Sutherland (2013-06-29) | [upper4675](formal/LeapsInBounds/Proofs/NarrowI.lean) |
| 4676 | [43510](https://math.mit.edu/~primegaps/tuples/admissible_4676_43510.txt) | **43508** | 2 | Sutherland (2013-06-27) | [upper4676](formal/LeapsInBounds/Proofs/NarrowI.lean) |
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
for mod in NarrowCertificate NarrowA NarrowB NarrowC NarrowD NarrowE NarrowF NarrowG NarrowH NarrowI NarrowJ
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
