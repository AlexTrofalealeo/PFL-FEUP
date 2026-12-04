% gets the Element in the position (X,Y) on the GameState
% getElem(+GameState, +X, +Y, -Element)
getElem(Board, X, Y, Elem):-
    nth0(Y, Board, Line),
    nth0(X, Line, Elem).

% gets the position (X,Y) of an Element on the GameState
% getPosition(+GameState, +Element, -X, -Y)
getPosition(Board, Pawn, X,Y):-
    nth0(Y, Board, Line),
    nth0(X, Line, Pawn).

%======================================================MOVE PAWN======================================================%

% changes the position (X,Y) of the GameState to Element
% change_element(+GameState, +X, +Y, +Element, -NewGameState)
change_element([H|T], X, 0, Pawn, [NH|T]) :- change_line(H, X, Pawn, NH).
change_element([H|T], X, Y, Pawn, [H|NT]) :- Y > 0,
                                        Y1 is Y - 1,
                                        change_element(T, X, Y1, Pawn, NT).

% found Y, finds the X to change position (X,Y) of the GameState to Element
% change_line(+GameState, +X, +Element, -NewGameState)
change_line([_|T], 0, Pawn, [Pawn|T]).
change_line([H|T], X, Pawn, [H|NT]) :- X > 0,
                                X1 is X - 1,
                                change_line(T, X1, Pawn, NT).

% changes Element to 0
% remove_element(+GameState, +Element, -NewGameState)
remove_element([], _, []).
remove_element([H|T], Pawn, [NH|NT]) :- remove_line(H, Pawn, NH),
                                    remove_element(T, Pawn, NT).

% searches for the Element in the line and changes it to 0
% remove_line(+GameState, +Element, -NewGameState)
remove_line([], _, []).
remove_line([Pawn|T], Pawn, [0|NT]) :- remove_line(T, Pawn, NT).
remove_line([H|T], Pawn, [H|NT]) :- dif(H, Pawn),
                                remove_line(T, Pawn, NT).

% moves the Pawn to the position (X,Y)
% move(+GameState, +X, +Y, +Pawn, -NewGameState)
move(Board,X,Y,Pawn,NewBoard):-
    getPosition(Board,Pawn,X1,Y1),
    change_element(Board,X1,Y1,0,B),
    change_element(B, X, Y, Pawn, NewBoard).

%======================================================POSSIBLE MOVEMENTS======================================================%

% retrives the Y coordinate from the destination
% possibleY(+Y,-Y)
possibleY([H|_],H).

% retrives the position (X,Y) from the Destination
% possibleX(+Destination, -X, -Y)
possibleX([H|T],H,Y):-
    possibleY(T,Y).

% gets the ListOfMoves according to the possible Destinations
% valid_moves(+GameState, +Destinations, -ListOfMoves, +Counter)
valid_moves(Board, [], Board, _).
valid_moves(Board, [H|T], Moves, Counter):-
    possibleX(H,X,Y),
    getElem(Board, X, Y, Elem),
    Elem==0,
    change_element(Board,X,Y,Counter,M),
    C is Counter+1,
    valid_moves(M, T, Moves, C).



%======================================================PRINT GAMESTATE======================================================%

% prints an Element from the game state
% printElement(+Element)
printElement(0):- write('|   ').
printElement(E):- (E=='o1';E=='o2';E=='x1';E=='x2'),
    write('| '),write(E).
printElement(E):- write('| '),write(E),write(' ').

% prints all elements of a GameState line
% printLine(+GameState)
printLine([]):- write('|'),nl.
printLine([H|T]):- printElement(H),
                printLine(T).

% prints the GameState
% display_game(+GameState)
display_game([]):-    write('|-------------------------------|'),nl,nl.
display_game([H|T]):- write('|-------------------------------|'),nl,
                printLine(H),
                display_game(T).

% gets the initial GameState
% initial_state(-GameState)
initial_state(Board):-
    Board=[[0,0,'o1',0,0,'o2',0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,0,0,0,0,0,0],
			[0,0,'x1',0,0,'x2',0,0]].