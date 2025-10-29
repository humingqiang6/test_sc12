% Prolog predicate to check if a number is even
is_even(Number) :-
    integer(Number),
    Number mod 2 =:= 0.

% Alternative implementation that also works with negative numbers
is_even_alt(Number) :-
    integer(Number),
    0 =:= Number mod 2.