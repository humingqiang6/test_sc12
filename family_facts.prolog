% Family facts database in Prolog
% Parents
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(david, eve).
parent(david, frank).
parent(diana, eve).
parent(diana, frank).
parent(bob, grace).
parent(bob, heidi).
parent(carol, iris).
parent(john, kyle).
parent(eve, kyle).

% Gender
male(alex).
female(betty).
male(david).
female(diana).
male(bob).
female(carol).
female(eve).
male(frank).
female(grace).
female(heidi).
female(iris).
male(john).
male(kyle).

% Spouses
spouse(alex, betty).
spouse(betty, alex).
spouse(david, diana).
spouse(diana, david).
spouse(bob, john).
spouse(john, bob).

% Rules
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Bro, Sib) :- sibling(Bro, Sib), male(Bro).
sister(Sis, Sib) :- sibling(Sis, Sib), female(Sis).