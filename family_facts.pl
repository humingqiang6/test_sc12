% База фактов о семье (Family facts base in Prolog)

% Родители (Parents)
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, elena).
parent(maria, dmitriy).
parent(ivan, svetlana).
parent(ivan, andrey).
parent(elena, oksana).
parent(dmitriy, oksana).

% Пол (Gender)
female(anna).
female(maria).
female(elena).
female(svetlana).
female(oksana).
male(petr).
male(ivan).
male(dmitriy).
male(andrey).

% Брак (Marriage)
married(anna, petr).
married(petr, anna).
married(maria, ivan).
married(ivan, maria).

% Правила (Rules)
mother(M, C) :- parent(M, C), female(M).
father(F, C) :- parent(F, C), male(F).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandmother(G, C) :- grandparent(G, C), female(G).
grandfather(G, C) :- grandparent(G, C), male(G).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(B, S) :- sibling(B, S), male(B).
sister(S, Sib) :- sibling(S, Sib), female(S).