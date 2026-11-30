% Machine-checked lemmas for famerank: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(scores_nonincreasing).
lemma_name(same_repos).
lemma_name(score_formula).

lemma(scores_nonincreasing, _, R) :- pairs_values(R, Vs), nonincreasing(Vs).
lemma(same_repos, In, R) :- findall(N, member(r(N,_,_,_), In), Ns), msort(Ns, A), pairs_keys(R, Ks), msort(Ks, A).
lemma(score_formula, In, R) :- forall(member(N-Sc, R), (memberchk(r(N,S,F,W), In), Sc =:= 3*S + 2*F + W)).
nonincreasing([]).
nonincreasing([_]).
nonincreasing([A,B|T]) :- A >= B, nonincreasing([B|T]).
