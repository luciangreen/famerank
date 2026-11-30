%% famerank - Repository fame leaderboard
%% Based on: Fame (fame), Prestige (prestige)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Repos, Ranked) :-
    maplist(keyed, Repos, Keyed),
    msort(Keyed, Sorted),
    maplist(unkey, Sorted, Ranked).

keyed(r(N, S, F, W), k(Neg, N)) :- Score is 3*S + 2*F + W, Neg is -Score.
unkey(k(Neg, N), N-Score) :- Score is -Neg.
