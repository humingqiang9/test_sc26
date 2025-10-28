% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины (Females)
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения (Parent relationships)
parent(иван, петр).
parent(иван, анна).
parent(мария, петр).
parent(мария, анна).
parent(петр, екатерина).
parent(петр, дарья).
parent(ольга, екатерина).
parent(ольга, дарья).
parent(сергей, андрей).
parent(екатерина, андрей).

% Предикаты для определения отца и матери (Father and mother predicates)
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Предикаты для определения ребенка (Child predicates)
child(Child, Parent) :- parent(Parent, Child).

% Брат и сестра (Brother and sister)
brother(Brother, Sibling) :- male(Brother), parent(Parent, Brother), parent(Parent, Sibling), Brother \= Sibling.
sister(Sister, Sibling2) :- female(Sister), parent(Parent, Sister), parent(Parent, Sibling2), Sister \= Sibling2.

% Дедушка и бабушка (Grandparents)
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, Parent), parent(Parent, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, Parent), parent(Parent, Grandchild).

% Дядя и тетя (Uncle and aunt)
uncle(Uncle, NieceNephew) :- male(Uncle), parent(Parent, NieceNephew), brother(Uncle, Parent).
aunt(Aunt, NieceNephew) :- female(Aunt), parent(Parent, NieceNephew), (sister(Aunt, Parent); sister(Aunt, Parent2), parent(Parent, Parent2)).