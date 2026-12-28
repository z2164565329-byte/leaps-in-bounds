"""Verify every claimed upper bound with Python 3.9+, offline, using no dependencies."""

import argparse
import json
import re
from math import isqrt
from pathlib import Path


def check(h, k, d):
    if len(h) != k or h[0] != 0 or h[-1] != d:
        raise ValueError(f"expected {k} entries with endpoints 0 and {d}")
    if any(a >= b for a, b in zip(h, h[1:])):
        raise ValueError("positions must be strictly increasing")
    count = 0
    for p in range(2, k + 1):
        if any(p % t == 0 for t in range(2, isqrt(p) + 1)):
            continue
        residues = bytearray(p)
        for a in h:
            residues[a % p] = 1
        if all(residues):
            raise ValueError(f"all classes modulo {p} are occupied")
        count += 1
    # For p > k at least one class is missed by the pigeonhole principle.
    return count


ROOT = Path(__file__).resolve().parent


def tuples():
    sizes = {}
    for path in sorted(ROOT.glob("narrow-tuples*.txt")):
        for block in path.read_text(encoding="ascii").strip().split("\n\n"):
            header, *lines = block.splitlines()
            k, d = map(int, header.split())
            if k in sizes:
                raise ValueError(f"duplicate size {k}")
            sizes[k] = d, list(map(int, " ".join(lines).split()))
    if not sizes:
        raise ValueError("no tuples")
    return sizes


def match_lean(sizes):
    checks = json.loads((ROOT / "replay-narrow.json").read_text())
    represented = set()
    for entry in checks:
        k, d = entry["args"]
        file = ROOT / "formal" / (entry["proofModule"].replace(".", "/") + ".lean")
        code = file.read_text(encoding="utf-8")
        match = re.search(rf"exact certify {k} {d}\s+0x([0-9a-f]+)\s", code)
        if not match:
            raise ValueError(f"certificate missing for {k}")
        word = int(match[1], 16)
        coords = [(word >> (16 * i)) & 65535 for i in range(k)]
        if sizes.get(k) != (d, coords) or k in represented or word >> (16 * k):
            raise ValueError(f"certificate data disagree for {k}")
        represented.add(k)
    if represented != sizes.keys():
        raise ValueError("size lists differ")
    print("Every Lean certificate uses the corresponding published coordinates.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--show", type=int, metavar="K", help="print just the K-tuple")
    parser.add_argument("--lean", action="store_true", help="also match the Lean inputs")
    args = parser.parse_args()
    data = tuples()
    if args.show is not None:
        if args.show not in data:
            parser.error("that size is absent")
        d, h = data[args.show]
        check(h, args.show, d)
        print(*h, sep="\n")
        return
    for k, (d, h) in sorted(data.items()):
        count = check(h, k, d)
        print(f"H({k}) <= {d}: OK ({count} primes tested)")
    print(f"Verified {len(data)} distinct sizes.")
    if args.lean:
        match_lean(data)


if __name__ == "__main__":
    main()
