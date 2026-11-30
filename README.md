# famerank

Repository fame leaderboard

Scores repositories `r(Name, Stars, Forks, Watchers)` with `3·Stars + 2·Forks + Watchers` and ranks them by score, highest first, breaking ties by name.

Based on: Fame (fame), Prestige (prestige)

## Usage

```prolog
?- consult('famerank.pl').

?- run([r(iq,0,0,0)], Out).
Out = [iq-0].

?- run([r(b,1,0,0),r(a,0,1,1)], Out).
Out = [a-3,b-3].

?- run([r(mnns,1,8,9),r(vissim,24,5,8),r(starlog,22,4,0),r(algebraplop2,19,0,1),r(s2a2,7,5,1),r(detlog,12,3,4)], Out).
Out = [vissim-90,starlog-74,algebraplop2-58,detlog-46,s2a2-32,mnns-28].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `famerank.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
