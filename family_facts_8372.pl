% База фактов о семье (Family facts database in Prolog)

% Родители (Parents)
parent(ivan, pavel).
parent(anna, pavel).
parent(ivan, maria).
parent(anna, maria).
parent(pavel, dmitriy).
parent(pavel, ekaterina).
parent(maria, alexey).
parent(maria, svetlana).

% Муж/жена (Husband/wife)
husband_wife(ivan, anna).
husband_wife(pavel, elena).
husband_wife(dmitriy, olga).
husband_wife(alexey, tatyana).

% Пол (Gender)
male(ivan).
male(pavel).
male(dmitriy).
male(alexey).

female(anna).
female(maria).
female(ekaterina).
female(svetlana).
female(elena).
female(olga).
female(tatyana).

% Правила (Rules)
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
son(Child, Parent) :- parent(Parent, Child), male(Child).
daughter(Child, Parent) :- parent(Parent, Child), female(Child).
grandparent(GrandParent, GrandChild) :- parent(GrandParent, X), parent(X, GrandChild).
grandfather(GrandFather, GrandChild) :- grandparent(GrandFather, GrandChild), male(GrandFather).
grandmother(GrandMother, GrandChild) :- grandparent(GrandMother, GrandChild), female(GrandMother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).