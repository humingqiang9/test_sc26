% Predicate to check if a number is even
% even(X) succeeds if X is an even number

even(X) :-
    X mod 2 =:= 0.

% Alternative implementation using recursion for non-negative integers
% even(0).
% even(X) :-
%     X > 0,
%     X1 is X - 2,
%     even(X1).