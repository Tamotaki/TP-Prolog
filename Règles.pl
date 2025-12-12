% Partie 2 :
% Exercice 2 :

aime(X, Y) :- mange(X, Y).

aime_fruit(Personne) :-
    mange(Personne, Aliment),
    type(Aliment, fruit).

meme_couleur(X, Y) :-
    couleur(X, C),
    couleur(Y, C),
    X \= Y.

aiment_la_meme_chose(A, B) :-
    mange(A, N),
    mange(B, N),
    A \= B.

% Partie 3 :
% Exercice 3 :

longueur([], 0).
longueur([_|T], N) :-
    longueur(T, N1),
    N is N1 + 1.

% Partie 3 :
% Exercice 4 :

somme([], 0).

somme([H|T], Resultat) :-
    somme(T, R1),
    Resultat is R1 + H.

% Partie 4 :
% Exercice 5 :

pere(P, E) :-
    homme(P),
    parent(P, E).

mere(M, E) :-
    femme(M),
    parent(M, E).

grand_parent(GP, E) :-
    parent(GP, P),
    parent(P, E).

ancetre(A, E) :-
    parent(A, E).
ancetre(A, E) :-
    parent(A, X),
    ancetre(X, E).

frere_ou_soeur(A, B) :-
    parent(P1, A),
    parent(P1, B),
    parent(P2, A),
    parent(P2, B),
    A \= B,
    P1 \= P2.

% Partie 5 :
% Exercice 7 :

membre(X, [X|_]).
membre(X, [_|T]) :-
    membre(X, T).

% Partie 5 :
% Exercice 8

max_liste([X], X).

max_liste([H|T], Max) :-
    max_liste(T, MaxReste),
    ( H >= MaxReste ->
        Max = H
    ;
        Max = MaxReste
    ).
