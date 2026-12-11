% Assignment 8: Family Tree in Prolog
% Facts use parent(Parent, Child); names are lowercase atoms.
parent(arthur, robert).
parent(helen, robert).
parent(arthur, linda).
parent(helen, linda).
parent(robert, emma).
parent(susan, emma).
parent(robert, noah).
parent(susan, noah).
parent(linda, olivia).
parent(mark, olivia).
parent(linda, liam).
parent(mark, liam).
parent(emma, ava).
parent(daniel, ava).
parent(olivia, mia).
parent(james, mia).

male(arthur).
male(robert).
male(mark).
male(noah).
male(liam).
male(daniel).
male(james).
female(helen).
female(linda).
female(susan).
female(emma).
female(olivia).
female(ava).
female(mia).

% Derived relationships
child(Child, Parent) :- parent(Parent, Child).
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent), parent(Parent, Grandchild).
% A grandparent is exactly two parent links away; ancestor/2 is recursive.
sibling(X, Y) :-
    dif(X, Y), parent(P, X), parent(P, Y).
cousin(X, Y) :-
    dif(X, Y), parent(PX, X), parent(PY, Y),
    sibling(PX, PY).
ancestor(Ancestor, Descendant) :- parent(Ancestor, Descendant).
ancestor(Ancestor, Descendant) :-
    parent(Ancestor, Intermediate), ancestor(Intermediate, Descendant).
descendant(Descendant, Ancestor) :- ancestor(Ancestor, Descendant).

% Unique answers for people with two shared parents:
% setof(X, sibling(X, emma), Siblings).
% setof(X, cousin(X, emma), Cousins).
