"""Verify every claimed upper bound with Python 3.9+, offline, using no dependencies."""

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


def main():
    data = Path(__file__).with_name("narrow-tuples.txt").read_text(encoding="ascii")
    sizes = set()
    for block in data.strip().split("\n\n"):
        header, *lines = block.splitlines()
        k, d = map(int, header.split())
        if k in sizes:
            raise ValueError(f"duplicate size {k}")
        sizes.add(k)
        h = list(map(int, " ".join(lines).split()))
        count = check(h, k, d)
        print(f"H({k}) <= {d}: OK ({count} primes tested)")
    if not sizes:
        raise ValueError("no tuples")
    print(f"Verified {len(sizes)} distinct sizes.")


if __name__ == "__main__":
    main()
