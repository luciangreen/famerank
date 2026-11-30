# Proof: famerank

## Specification

`run(Rs, Ranked)`: Ranked lists `Name-Score` for each repo, with `Score = 3S + 2F + W`, sorted by descending score and then ascending name.

## Proof

**Correctness.** Each repo is keyed as `k(−Score, Name)`. In standard order, `msort/2` sorts by the first argument and then the second, so it gives ascending −Score (descending Score) with ties ordered by ascending Name. `unkey/2` then restores the score.

**Properties.** Because msort gives a permutation, the same repos appear, which the `same_repos` lemma checks. The output order is the lexicographic order on (−Score, Name), which implies `scores_nonincreasing`.

**Determinism.** maplist with functional clauses, and msort, each give one answer.

## Lemmas (machine-checked on all 200 pairs)

- `scores_nonincreasing`
- `same_repos`
- `score_formula`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
