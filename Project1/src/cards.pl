% gets possible pawn Destinations for each Card
% cardDestinations(+Card, +GameState, +X, +Y, +Counter, -Destinations)

%----------------------CARD1--------------------------%
    /*
        (*) *
    */
    cardDestinations(1,Board,X,Y,1,[[M,Y]|T]) :-
        M is X+1,
        M < 8,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(1,Board,X,Y,2,T).
    cardDestinations(1,Board,X,Y,1,T):-cardDestinations(1,Board,X,Y,2,T).

    /*
        * (*)
    */
    cardDestinations(1,Board,X,Y,2,[[M,Y]|T]) :-
        M is X-1,
        M >= 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(1,Board,X,Y,3,T).
    cardDestinations(1,Board,X,Y,2,T):-cardDestinations(1,Board,X,Y,3,T).

    /*
        (*)
         *
    */
    cardDestinations(1,Board,X,Y,3,[[X,M]|T]) :-
        M is Y+1,
        M < 8,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(1,Board,X,Y,4,T).
    cardDestinations(1,Board,X,Y,3,T):-cardDestinations(1,Board,X,Y,4,T).

    /*
         *
        (*)
    */
    cardDestinations(1,Board,X,Y,4,[[X,M]|T]) :-
        M is Y-1,
        M >= 0,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(1,Board,X,Y,5,T).
    cardDestinations(1,Board,X,Y,4,T):-cardDestinations(1,Board,X,Y,5,T).

    cardDestinations(1,_,_,_,5,[]).


%----------------------CARD2--------------------------%
    /*
        (*) * * *
    */
    cardDestinations(2,Board,X,Y,1,[[M,Y]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(2,Board,X,Y,2,T).
    cardDestinations(2,Board,X,Y,1,T):-cardDestinations(2,Board,X,Y,2,T).

    /*
        * * * (*)
    */
    cardDestinations(2,Board,X,Y,2,[[M,Y]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X-2,
        M2 >= 0,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X-3,
        M >= 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(2,Board,X,Y,3,T).
    cardDestinations(2,Board,X,Y,2,T):-cardDestinations(2,Board,X,Y,3,T).

    /*
        (*)
         *
         *
         *
    */
    cardDestinations(2,Board,X,Y,3,[[X,M]|T]) :-
        M1 is Y+1,
        M1 < 8,
        getElem(Board,X,M1,Elem1),
        Elem1 == 0,
        M2 is Y+2,
        M2 < 8,
        getElem(Board,X,M2,Elem2),
        Elem2 == 0,
        M is Y+3,
        M < 8,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(2,Board,X,Y,4,T).
    cardDestinations(2,Board,X,Y,3,T):-cardDestinations(2,Board,X,Y,4,T).

    /*
         *
         *
         *
        (*)
    */
    cardDestinations(2,Board,X,Y,4,[[X,M]|T]) :-
        M1 is Y-1,
        M1 >= 0,
        getElem(Board,X,M1,Elem1),
        Elem1 == 0,
        M2 is Y-2,
        M2 >= 0,
        getElem(Board,X,M2,Elem2),
        Elem2 == 0,
        M is Y-3,
        M >= 0,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(2,Board,X,Y,5,T).
    cardDestinations(2,Board,X,Y,4,T):-cardDestinations(2,Board,X,Y,5,T).

    cardDestinations(2,_,_,_,5,[]).


%----------------------CARD3--------------------------%
    /*
        (*) * *
    */
    cardDestinations(3,Board,X,Y,1,[[M,Y]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X+2,   
        M < 8,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(3,Board,X,Y,2,T).
    cardDestinations(3,Board,X,Y,1,T):-cardDestinations(3,Board,X,Y,2,T).

    /*
        * * (*)
    */
    cardDestinations(3,Board,X,Y,2,[[M,Y]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X-2,
        M >= 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(3,Board,X,Y,3,T).
    cardDestinations(3,Board,X,Y,2,T):-cardDestinations(3,Board,X,Y,3,T).

    /*
        (*)
         *
         *
    */
    cardDestinations(3,Board,X,Y,3,[[X,M]|T]) :-
        M1 is Y+1,
        M1 < 8,
        getElem(Board,X,M1,Elem1),
        Elem1 == 0,
        M is Y+2,
        M < 8,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(3,Board,X,Y,4,T).
    cardDestinations(3,Board,X,Y,3,T):-cardDestinations(3,Board,X,Y,4,T).

    /*
         *
         *
        (*)
    */
    cardDestinations(3,Board,X,Y,4,[[X,M]|T]) :-
        M1 is Y-1,
        M1 >= 0,
        getElem(Board,X,M1,Elem1),
        Elem1 == 0,
        M is Y-2,
        M >= 0,
        getElem(Board,X,M,Elem),
        Elem == 0,
        cardDestinations(3,Board,X,Y,5,T).
    cardDestinations(3,Board,X,Y,4,T):-cardDestinations(3,Board,X,Y,5,T).

    cardDestinations(3,_,_,_,5,[]).


%----------------------CARD4--------------------------%
    /*
        (*) * * *
                *
                *
    */
    cardDestinations(4,Board,X,Y,1,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        N is Y+2,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,2,T).
    cardDestinations(4,Board,X,Y,1,T):-cardDestinations(4,Board,X,Y,2,T).

    /*
                *
                *
        (*) * * *
    */
    cardDestinations(4,Board,X,Y,2,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        N is Y-2,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,3,T).
    cardDestinations(4,Board,X,Y,2,T):-cardDestinations(4,Board,X,Y,3,T).

    /*
        (*) * *
              *
              *
              *
    */
    cardDestinations(4,Board,X,Y,3,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X+2,
        M < 8,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y+2,
        N2<8,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y+3,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,4,T).
    cardDestinations(4,Board,X,Y,3,T):-cardDestinations(4,Board,X,Y,4,T).

    /*
              *
              *
              *
        (*) * *
    */
    cardDestinations(4,Board,X,Y,4,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X+2,
        M < 8,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y-2,
        N2>=0,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y-3,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,5,T).
    cardDestinations(4,Board,X,Y,4,T):-cardDestinations(4,Board,X,Y,5,T).

    /*
        * * * (*)
        *
        *
    */
    cardDestinations(4,Board,X,Y,5,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X-2,
        M2 >= 0,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X-3,   
        M >= 0,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        N is Y+2,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,6,T).
    cardDestinations(4,Board,X,Y,5,T):-cardDestinations(4,Board,X,Y,6,T).

    /*
        *
        *
        * * * (*)
    */
    cardDestinations(4,Board,X,Y,6,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X-2,
        M2 >= 0,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X-3,   
        M >= 0,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        N is Y-2,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,7,T).
    cardDestinations(4,Board,X,Y,6,T):-cardDestinations(4,Board,X,Y,7,T).

    /*
        * * (*)
        *
        *
        *
    */
    cardDestinations(4,Board,X,Y,7,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X-2,
        M >= 0,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y+2,
        N2<8,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y+3,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,8,T).
    cardDestinations(4,Board,X,Y,7,T):-cardDestinations(4,Board,X,Y,8,T).

    /*
        *
        *
        *
        * * (*)
    */
    cardDestinations(4,Board,X,Y,8,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M is X-2,
        M >= 0,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y-2,
        N2>=0,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y-3,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,9,T).
    cardDestinations(4,Board,X,Y,8,T):-cardDestinations(4,Board,X,Y,9,T).

    /*
        (*)
         *
         *
         * * *
    */
    cardDestinations(4,Board,X,Y,9,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        M is X+2,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,10,T).
    cardDestinations(4,Board,X,Y,9,T):-cardDestinations(4,Board,X,Y,10,T).

    /*
           (*)
            *
            *
        * * *
    */
    cardDestinations(4,Board,X,Y,10,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        M is X-2,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,11,T).
    cardDestinations(4,Board,X,Y,10,T):-cardDestinations(4,Board,X,Y,11,T).

    /*
        (*)
         *
         * * * *
    */
    cardDestinations(4,Board,X,Y,11,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N is Y+2,
        N < 8,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X+2,
        M2<8,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X+3,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,12,T).
    cardDestinations(4,Board,X,Y,11,T):-cardDestinations(4,Board,X,Y,12,T).

    /*
             (*)
              *
        * * * *
    */
    cardDestinations(4,Board,X,Y,12,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N is Y+2,   
        N < 8,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X-2,
        M2>=0,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X-3,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,13,T).
    cardDestinations(4,Board,X,Y,12,T):-cardDestinations(4,Board,X,Y,13,T).

    /*
         * * *
         *
         *
        (*)
    */
    cardDestinations(4,Board,X,Y,13,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y-2,
        N2 >= 0,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y-3,   
        N >= 0,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        M is X+2,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,14,T).
    cardDestinations(4,Board,X,Y,13,T):-cardDestinations(4,Board,X,Y,14,T).

    /*
        * * *
            *
            *
           (*)
    */
    cardDestinations(4,Board,X,Y,14,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y-2,
        N2 >=0,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y-3,   
        N >=0,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        M is X-2,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,15,T).
    cardDestinations(4,Board,X,Y,14,T):-cardDestinations(4,Board,X,Y,15,T).

    /*
         * * * *
         *
        (*)
    */
    cardDestinations(4,Board,X,Y,15,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N is Y-2,
        N >=0,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X+2,
        M2<8,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X+3,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,16,T).
    cardDestinations(4,Board,X,Y,15,T):-cardDestinations(4,Board,X,Y,16,T).

    /*
        * * * *
              *
             (*)
    */
    cardDestinations(4,Board,X,Y,16,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N is Y-2,   
        N >=0,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X-2,
        M2>=0,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X-3,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(4,Board,X,Y,17,T).
    cardDestinations(4,Board,X,Y,16,T):-cardDestinations(4,Board,X,Y,17,T).

    cardDestinations(4,_,_,_,17,[]).


%----------------------CARD5--------------------------%
    
    /*
        (*)    *
         * * * *
    */
    cardDestinations(5,Board,X,Y,1,[[M,Y]|T]) :-
        N1 is Y+1,
        N1<8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,N1,Elem3),
        Elem3 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,2,T).
    cardDestinations(5,Board,X,Y,1,T):-cardDestinations(5,Board,X,Y,2,T).

    /*
        *    (*)
        * * * *
    */
    cardDestinations(5,Board,X,Y,2,[[M,Y]|T]) :-
        N1 is Y+1,
        N1<8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        M1 is X-1,
        M1 >=0,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        M2 is X-2,
        M2 >=0,
        getElem(Board,M2,N1,Elem3),
        Elem3 == 0,
        M is X-3,   
        M >=0,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,3,T).
    cardDestinations(5,Board,X,Y,2,T):-cardDestinations(5,Board,X,Y,3,T).

    /*
         * * * *
        (*)    *
    */
    cardDestinations(5,Board,X,Y,3,[[M,Y]|T]) :-
        N1 is Y-1,
        N1>=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,N1,Elem3),
        Elem3 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,4,T).
    cardDestinations(5,Board,X,Y,3,T):-cardDestinations(5,Board,X,Y,4,T).

    /*
        * * * *
        *    (*)
    */
    cardDestinations(5,Board,X,Y,4,[[M,Y]|T]) :-
        N1 is Y-1,
        N1>=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        M1 is X-1,
        M1 >=0,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        M2 is X-2,
        M2 >=0,
        getElem(Board,M2,N1,Elem3),
        Elem3 == 0,
        M is X-3,   
        M >=0,
        getElem(Board,M,N1,Elem4),
        Elem4 == 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,5,T).
    cardDestinations(5,Board,X,Y,4,T):-cardDestinations(5,Board,X,Y,5,T).

    /*
        (*) *
            *
            *
         *  *   
    */
    cardDestinations(5,Board,X,Y,5,[[X,N]|T]) :-
        M1 is X+1,
        M1<8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,M1,N2,Elem3),
        Elem3 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,6,T).
    cardDestinations(5,Board,X,Y,5,T):-cardDestinations(5,Board,X,Y,6,T).

    /*
        * (*)
        *
        *
        *  *   
    */
    cardDestinations(5,Board,X,Y,6,[[X,N]|T]) :-
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,M1,N2,Elem3),
        Elem3 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,7,T).
    cardDestinations(5,Board,X,Y,6,T):-cardDestinations(5,Board,X,Y,7,T).

    /*
         *  *
            *
            *
        (*) *   
    */
    cardDestinations(5,Board,X,Y,7,[[X,N]|T]) :-
        M1 is X+1,
        M1<8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        N1 is Y-1,
        N1 >=0,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        N2 is Y-2,
        N2 >=0,
        getElem(Board,M1,N2,Elem3),
        Elem3 == 0,
        N is Y-3,   
        N >=0,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,8,T).
    cardDestinations(5,Board,X,Y,7,T):-cardDestinations(5,Board,X,Y,8,T).

    /*
        *  *
        *
        *
        * (*)   
    */
    cardDestinations(5,Board,X,Y,8,[[X,N]|T]) :-
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        N1 is Y-1,
        N1 >=0,
        getElem(Board,M1,N1,Elem2),
        Elem2 == 0,
        N2 is Y-2,
        N2 >=0,
        getElem(Board,M1,N2,Elem3),
        Elem3 == 0,
        N is Y-3,   
        N >=0,
        getElem(Board,M1,N,Elem4),
        Elem4 == 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(5,Board,X,Y,9,T).
    cardDestinations(5,Board,X,Y,8,T):-cardDestinations(5,Board,X,Y,9,T).

    cardDestinations(5,_,_,_,9,[]).

%----------------------CARD6--------------------------%
    /*
        (*) * * *
                *
    */
    cardDestinations(6,Board,X,Y,1,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N is Y+1,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,2,T).
    cardDestinations(6,Board,X,Y,1,T):-cardDestinations(6,Board,X,Y,2,T).

    /*
                *
        (*) * * *
    */
    cardDestinations(6,Board,X,Y,2,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X+2,
        M2 < 8,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X+3,   
        M < 8,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N is Y-1,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,3,T).
    cardDestinations(6,Board,X,Y,2,T):-cardDestinations(6,Board,X,Y,3,T).

    /*
        (*) *
            *
            *
            *
    */
    cardDestinations(6,Board,X,Y,3,[[M,N]|T]) :-
        M is X+1,
        M < 8,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y+2,
        N2<8,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y+3,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,4,T).
    cardDestinations(6,Board,X,Y,3,T):-cardDestinations(6,Board,X,Y,4,T).

    /*
            *
            *
            *
        (*) *
    */
    cardDestinations(6,Board,X,Y,4,[[M,N]|T]) :-
        M is X+1,
        M < 8,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y-2,
        N2>=0,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y-3,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,5,T).
    cardDestinations(6,Board,X,Y,4,T):-cardDestinations(6,Board,X,Y,5,T).

    /*
        * * * (*)
        *
    */
    cardDestinations(6,Board,X,Y,5,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X-2,
        M2 >= 0,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X-3,   
        M >= 0,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N is Y+1,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,6,T).
    cardDestinations(6,Board,X,Y,5,T):-cardDestinations(6,Board,X,Y,6,T).

    /*
        *
        * * * (*)
    */
    cardDestinations(6,Board,X,Y,6,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        getElem(Board,M1,Y,Elem1),
        Elem1 == 0,
        M2 is X-2,
        M2 >= 0,
        getElem(Board,M2,Y,Elem2),
        Elem2 == 0,
        M is X-3,   
        M >= 0,
        getElem(Board,M,Y,Elem3),
        Elem3 == 0,
        N is Y-1,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,7,T).
    cardDestinations(6,Board,X,Y,6,T):-cardDestinations(6,Board,X,Y,7,T).

    /*
        * (*)
        *
        *
        *
    */
    cardDestinations(6,Board,X,Y,7,[[M,N]|T]) :-
        M is X-1,
        M >= 0,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y+1,
        N1<8,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y+2,
        N2<8,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y+3,
        N<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,8,T).
    cardDestinations(6,Board,X,Y,7,T):-cardDestinations(6,Board,X,Y,8,T).

    /*
        *
        *
        *
        * (*)
    */
    cardDestinations(6,Board,X,Y,8,[[M,N]|T]) :-
        M is X-1,
        M >= 0,
        getElem(Board,M,Y,Elem2),
        Elem2 == 0,
        N1 is Y-1,
        N1>=0,
        getElem(Board,M,N1,Elem3),
        Elem3 == 0,
        N2 is Y-2,
        N2>=0,
        getElem(Board,M,N2,Elem4),
        Elem4 == 0,
        N is Y-3,
        N>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,9,T).
    cardDestinations(6,Board,X,Y,8,T):-cardDestinations(6,Board,X,Y,9,T).

    /*
        (*)
         *
         *
         * *
    */
    cardDestinations(6,Board,X,Y,9,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M is X+1,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,10,T).
    cardDestinations(6,Board,X,Y,9,T):-cardDestinations(6,Board,X,Y,10,T).

    /*
         (*)
          *
          *
        * *
    */
    cardDestinations(6,Board,X,Y,10,[[M,N]|T]) :-
        N1 is Y+1,
        N1 < 8,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y+2,
        N2 < 8,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y+3,   
        N < 8,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M is X-1,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,11,T).
    cardDestinations(6,Board,X,Y,10,T):-cardDestinations(6,Board,X,Y,11,T).

    /*
        (*)
         * * * *
    */
    cardDestinations(6,Board,X,Y,11,[[M,N]|T]) :-
        N is Y+1,
        N < 8,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X+2,
        M2<8,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X+3,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,12,T).
    cardDestinations(6,Board,X,Y,11,T):-cardDestinations(6,Board,X,Y,12,T).

    /*
             (*)
        * * * *
    */
    cardDestinations(6,Board,X,Y,12,[[M,N]|T]) :-
        N is Y+1,
        N < 8,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X-2,
        M2>=0,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X-3,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,13,T).
    cardDestinations(6,Board,X,Y,12,T):-cardDestinations(6,Board,X,Y,13,T).

    /*
         * *
         *
         *
        (*)
    */
    cardDestinations(6,Board,X,Y,13,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y-2,
        N2 >= 0,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y-3,   
        N >= 0,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M is X+1,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,14,T).
    cardDestinations(6,Board,X,Y,13,T):-cardDestinations(6,Board,X,Y,14,T).

    /*
        * *
          *
          *
         (*)
    */
    cardDestinations(6,Board,X,Y,14,[[M,N]|T]) :-
        N1 is Y-1,
        N1 >=0,
        getElem(Board,X,N1,Elem1),
        Elem1 == 0,
        N2 is Y-2,
        N2 >=0,
        getElem(Board,X,N2,Elem2),
        Elem2 == 0,
        N is Y-3,   
        N >=0,
        getElem(Board,X,N,Elem3),
        Elem3 == 0,
        M is X-1,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,15,T).
    cardDestinations(6,Board,X,Y,14,T):-cardDestinations(6,Board,X,Y,15,T).

    /*
         * * * *
        (*)
    */
    cardDestinations(6,Board,X,Y,15,[[M,N]|T]) :-
        N is Y-1,
        N >=0,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X+1,
        M1<8,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X+2,
        M2<8,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X+3,
        M<8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,16,T).
    cardDestinations(6,Board,X,Y,15,T):-cardDestinations(6,Board,X,Y,16,T).

    /*
        * * * *
             (*)
    */
    cardDestinations(6,Board,X,Y,16,[[M,N]|T]) :-
        N is Y-1,
        N >=0,
        getElem(Board,X,N,Elem2),
        Elem2 == 0,
        M1 is X-1,
        M1>=0,
        getElem(Board,M1,N,Elem3),
        Elem3 == 0,
        M2 is X-2,
        M2>=0,
        getElem(Board,M2,N,Elem4),
        Elem4 == 0,
        M is X-3,
        M>=0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(6,Board,X,Y,17,T).
    cardDestinations(6,Board,X,Y,16,T):-cardDestinations(6,Board,X,Y,17,T).

    cardDestinations(6,_,_,_,17,[]).


%----------------------CARD7--------------------------%
    /*
        (*)   *
            *
    */
    cardDestinations(7,Board,X,Y,1,[[M,Y]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X+2,   
        M < 8,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,2,T).
    cardDestinations(7,Board,X,Y,1,T):-cardDestinations(7,Board,X,Y,2,T).

    /*
           *
        (*)   *
    */
    cardDestinations(7,Board,X,Y,2,[[M,Y]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X+2,   
        M < 8,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,3,T).
    cardDestinations(7,Board,X,Y,2,T):-cardDestinations(7,Board,X,Y,3,T).

    /*
        *   (*)
          *
    */
    cardDestinations(7,Board,X,Y,3,[[M,Y]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X-2,   
        M >= 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,4,T).
    cardDestinations(7,Board,X,Y,3,T):-cardDestinations(7,Board,X,Y,4,T).

    /*
          *
        *   (*)
    */
    cardDestinations(7,Board,X,Y,4,[[M,Y]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X-2,   
        M >= 0,
        getElem(Board,M,Y,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,5,T).
    cardDestinations(7,Board,X,Y,4,T):-cardDestinations(7,Board,X,Y,5,T).

    /*
        (*)
            *
         *
    */
    cardDestinations(7,Board,X,Y,5,[[X,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        N is Y+2,   
        N < 8,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,6,T).
    cardDestinations(7,Board,X,Y,5,T):-cardDestinations(7,Board,X,Y,6,T).

    /*
          (*)
        *
           *
    */
    cardDestinations(7,Board,X,Y,6,[[X,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        N is Y+2,   
        N < 8,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,7,T).
    cardDestinations(7,Board,X,Y,6,T):-cardDestinations(7,Board,X,Y,7,T).

    /*
         *
            *
        (*)
    */
    cardDestinations(7,Board,X,Y,7,[[X,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        N is Y-2,   
        N >= 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,8,T).
    cardDestinations(7,Board,X,Y,7,T):-cardDestinations(7,Board,X,Y,8,T).

    /*
           *
        *
          (*)
    */
    cardDestinations(7,Board,X,Y,8,[[X,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        N is Y-2,   
        N >= 0,
        getElem(Board,X,N,Elem),
        Elem == 0,
        cardDestinations(7,Board,X,Y,9,T).
    cardDestinations(7,Board,X,Y,8,T):-cardDestinations(7,Board,X,Y,9,T).

    cardDestinations(7,_,_,_,9,[]).


%----------------------CARD8--------------------------%
    /*
        (*)
            *
               *
    */
    cardDestinations(8,Board,X,Y,1,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X+2,   
        M < 8,
        N is Y+2,
        N < 8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(8,Board,X,Y,2,T).
    cardDestinations(8,Board,X,Y,1,T):-cardDestinations(8,Board,X,Y,2,T).

    /*
            (*)
          *
        *
    */
    cardDestinations(8,Board,X,Y,2,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y+1,
        N1 < 8,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X-2,   
        M >= 0,
        N is Y+2,
        N < 8,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(8,Board,X,Y,3,T).
    cardDestinations(8,Board,X,Y,2,T):-cardDestinations(8,Board,X,Y,3,T).

    /*
               *
            *
        (*)
    */
    cardDestinations(8,Board,X,Y,3,[[M,N]|T]) :-
        M1 is X+1,
        M1 < 8,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X+2,   
        M < 8,
        N is Y-2,
        N >= 0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(8,Board,X,Y,4,T).
    cardDestinations(8,Board,X,Y,3,T):-cardDestinations(8,Board,X,Y,4,T).

    /*
        *
           *
             (*)
    */
    cardDestinations(8,Board,X,Y,4,[[M,N]|T]) :-
        M1 is X-1,
        M1 >= 0,
        N1 is Y-1,
        N1 >= 0,
        getElem(Board,M1,N1,Elem1),
        Elem1 == 0,
        M is X-2,   
        M >= 0,
        N is Y-2,
        N >= 0,
        getElem(Board,M,N,Elem),
        Elem == 0,
        cardDestinations(8,Board,X,Y,5,T).
    cardDestinations(8,Board,X,Y,4,T):-cardDestinations(8,Board,X,Y,5,T).

    cardDestinations(8,_,_,_,5,[]).


% selects the Card to obtain Destinations
% selectCard(+Card, +GameState, +X, +Y, -Destinations)
selectCard(Card,Board,X,Y,Dest):-
    cardDestinations(Card,Board,X,Y,1,D),
    verifyDestinations(X,Y,D,Dest).

% checks for destinations and adds Traxit destinations if not
% verifyDestinations(+X, +Y, +Destinations, -VerifiedDestinations)
verifyDestinations(X,Y,[],[[X,0],[X,7],[0,Y],[7,Y]]).

verifyDestinations(_, _, D, D):-
    length(D, L),
    L>0.

%=======================RANDOM CARD==================%

% finds the Card in position CardNum of Cards
% getCard(+Cards, +CardNum, -Num)
getCard([H|_],1,H).
getCard([_|T],X,Card):-
    X1 is X-1,
    getCard(T,X1,Card).

% selects a random Card
% randomCard(+Cards, -Card)
randomCard(Cards, Card):-
    length(Cards, L),
    L1 is L+1,
    random(1,L1,X),
    getCard(Cards,X, Card).

%=======================CHOOSE CARD (hard)===============%

% gets the card with worst maximum score
% getWorstCard(+Player, +GameState, +Cards, ?Card, +MinPoints, -WorstCard)
getWorstCard(_, _, [], Card, _, Card):-!.
getWorstCard(2, Board, [H|T], Card, Min, WorstCard):-
    choose_move(1, Board, H, _, _, _, Level),
    Level>Min,
	getWorstCard(2, Board, T, Card, Min, WorstCard).

getWorstCard(2, Board, [H|T], _, Min, WorstCard):-
    choose_move(1, Board, H, _, _, _, Level),
    Level=<Min,
	getWorstCard(2, Board, T, H, Level, WorstCard).


getWorstCard(1, Board, [H|T], Card, Min, WorstCard):-
    choose_move(2, Board, H, _, _, _, Level),
    Level>=Min,
	getWorstCard(1, Board, T, Card, Min, WorstCard).

getWorstCard(1, Board, [H|T], _, Min, WorstCard):-
    choose_move(2, Board, H, _, _, _, Level),
    Level<Min,
	getWorstCard(1, Board, T, H, Level, WorstCard).

% chooses the Card that gives the worst score to the opposition
% chooseCard_hard(+Player, +GameState, +Cards, -Card)
chooseCard_hard(1, Board, Cards, Card):-
    getWorstCard(1, Board, Cards, _, 101, Card).

chooseCard_hard(2, Board, Cards, Card):-
    getWorstCard(2, Board, Cards, _, 101, Card).

%=====================REMOVE CARD=====================%

% removes the Card from the deck
% removeCard(+Cards, +Card, -NewCards)
removeCard([],_,_).
removeCard([Card|T], Card, T2):-
    removeCard(T,Card,T2).
removeCard([H|T], Card, [H|NT]):-
    dif(H,Card),
    removeCard(T,Card,NT).



%================================================== PRINT CARDS ==================================================%

% prints the lines in the cards
% printCardLines(+NumOfCardsLeftToPrint)
printCardLines(0):- nl.
printCardLines(L):-
    write('|-------| '),
    L1 is L-1,
    printCardLines(L1).

% prints the Card
% printLine_card(+Line, +Card)
printLine_card(1,1):-write('| | | | | ').
printLine_card(1,2):-write('| | | | | ').
printLine_card(1,3):-write('| | | | | ').
printLine_card(1,4):-write('|*|*|*|*| ').
printLine_card(1,5):-write('|*|*|*|*| ').
printLine_card(1,6):-write('| | | | | ').
printLine_card(1,7):-write('| | | | | ').
printLine_card(1,8):-write('| |*| | | ').

printLine_card(2,1):-write('| |*|*| | ').
printLine_card(2,2):-write('|*|*|*|*| ').
printLine_card(2,3):-write('|*|*|*| | ').
printLine_card(2,4):-write('| | | |*| ').
printLine_card(2,5):-write('|*| | |*| ').
printLine_card(2,6):-write('| | | |*| ').
printLine_card(2,7):-write('| |*| | | ').
printLine_card(2,8):-write('| | |*| | ').

printLine_card(3,1):-write('| | | | | ').
printLine_card(3,2):-write('| | | | | ').
printLine_card(3,3):-write('| | | | | ').
printLine_card(3,4):-write('| | | |*| ').
printLine_card(3,5):-write('| | | | | ').
printLine_card(3,6):-write('|*|*|*|*| ').
printLine_card(3,7):-write('|*| |*| | ').
printLine_card(3,8):-write('| | | |*| ').

% prints the deck of Cards
% printCard(+Line, +Cards)
printCard(1,[]):- nl.
printCard(1,[H|T]):-
    printLine_card(1,H),
    printCard(1,T).

printCard(2,[]):- nl.
printCard(2,[H|T]):-
    printLine_card(2,H),
    printCard(2,T).

printCard(3,[]):- nl.
printCard(3,[H|T]):-
    printLine_card(3,H),
    printCard(3,T).

% prints arrows pointing to the card
% printArrows(+NumOfCardsLeftToPrint)
printArrows(0):- nl.
printArrows(L):-
    write('    ^     '),
    L1 is L-1,
    printArrows(L1).

% prints the number of the card
% printEnd(+Cards)
printEnd([]):- nl.
printEnd([H|T]):-
    write('    '),
    write(H),
    write('     '),
    printEnd(T).

% manages the printing of all elements of the deck of Cards
% printCards(+Cards)
printCards(Cards):-
    length(Cards, L),
    printCardLines(L),
    printCard(1,Cards),
    printCardLines(L),
    printCard(2,Cards),
    printCardLines(L),
    printCard(3,Cards),
    printCardLines(L),
    printArrows(L),
    printEnd(Cards).

% prints a specific Card
% printCard(+Card)
printCard(Card):-
    printCardLines(1),
    printLine_card(1,Card),nl,
    printCardLines(1),
    printLine_card(2,Card),nl,
    printCardLines(1),
    printLine_card(3,Card),nl,
    printCardLines(1).
