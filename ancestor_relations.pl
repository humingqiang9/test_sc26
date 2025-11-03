% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系规则（可以处理任意代数的祖孙关系）
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 定义孙子关系规则（反向关系）
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义后代关系规则（反向关系）
descendant(Z, X) :-
    ancestor(X, Z).