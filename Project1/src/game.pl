% valueXY(+X, +Y, -Points)

% position (X,Y) has 0 points
valueXY(X,Y,0):-
    (X==0;X==7;Y==0;Y==7),
    !.

% position (X,Y) has 25 points
valueXY(X,Y,25):-
    ((X==1;X==6),Y=\=0, Y=\=7);((Y==1;Y==6),X=\=0, X=\=7),
    !.

% position (X,Y) has 50 points
valueXY(X,Y,50):-
    ((X==2;X==5),Y=\=0, Y=\=7,Y=\=1, Y=\=6);((Y==2;Y==5),X=\=0, X=\=7,X=\=1, X=\=6),
    !.

% position (X,Y) has 100 points
valueXY(X,Y,100):-
    (X==3;X==4),(Y==3;Y==4),
    !.


% retrieves the Pawn's Points according to its position
% value(+GameState, +Pawn, -Points)
value(Board,Pawn,Level):-
    getPosition(Board,Pawn,X,Y),
    valueXY(X,Y,Level).

% retrieves addicional Points if both of the Player's pawns are on the top level
% getPoints(+Gamestate, +Player, -Points)
getPoints(Board, 1, 50):-
    value(Board,'o1',Level1),
    value(Board,'o2',Level2),
    Level1==100, Level2==100,!.

getPoints(Board, 2, 50):-
    value(Board,'x1',Level1),
    value(Board,'x2',Level2),
    Level1==100,Level2==100,!.

getPoints(_, _, 0).

% determines the winner of the game
% game_over(+Player1Points, +Player2Points)
game_over(O, X):-
    O > X,
    write('|===================================|'),nl,
    write('| PLAYER 1 WINS!                    |'),nl,
    write('|===================================|'),nl.

game_over(O, X):-
    O < X,
    write('|===================================|'),nl,
    write('| PLAYER 2 WINS!                    |'),nl,
    write('|===================================|'),nl.

game_over(O, X):-
    O == X,
    write('|===================================|'),nl,
    write('| IT IS A DRAW!                     |'),nl,
    write('|===================================|'),nl.


% selects the Player's Pawn
% selectPawn(+Player, +PawnNumber, -Pawn)
selectPawn(1, 1 ,'o1').

selectPawn(1, 2, 'o2').

selectPawn(2, 1, 'x1').

selectPawn(2, 2, 'x2').

%------------------------------H vs H-------------------------------%

% checks which pawns can be played
% checkMoves(+Player, +Pawn1PossibleMoves, +Pawn2PossibleMoves, -Pawn)
checkMoves(Player, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], Pawn):-
    write('NO POSSIBLE MOVES: MOVE A PAWN TO THE LOWEST LEVEL'),nl,
    choosePawn(Player, 0, Pawn), !.

checkMoves(Player, [[_,0],[_,7],[0,_],[7,_]], Dest2, Pawn):-
    length(Dest2, L),
    L>0,
    choosePawn(Player, 2, Pawn).

checkMoves(Player, Dest1, [[_,0],[_,7],[0,_],[7,_]], Pawn):-
    length(Dest1, L),
    L>0,
    choosePawn(Player, 1, Pawn).

checkMoves(Player, Dest1, Dest2, Pawn):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    choosePawn(Player, 0, Pawn).
% chooses the Pawn to be moved
% choosePawn(+GameState, +Player, +Card, -Pawn)
choosePawn(Board, 1, Card, Pawn):-
    getPosition(Board,'o1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'o2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves(1, Dest1, Dest2, Pawn).

choosePawn(Board, 2, Card, Pawn):-
    getPosition(Board,'x1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'x2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves(2, Dest1, Dest2, Pawn).

% retrieves the user input
% choosePawn(+Player, +OptionsAvailableCode, -Pawn)
choosePawn(1, 0, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
    write('| 1. o1            |'),nl,
	write('| 2. o2            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(1, P, Pawn).

choosePawn(1, 1, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
    write('| 1. o1            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(1, P, Pawn).

choosePawn(1, 2, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
	write('| 2. o2            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(1, P, Pawn).

choosePawn(2, 0, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
    write('| 1. x1            |'),nl,
	write('| 2. x2            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(2, P, Pawn).

choosePawn(2, 1, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
    write('| 1. x1            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(2, P, Pawn).

choosePawn(2, 2, Pawn):-
    write('|------------------|'),nl,
	write('| SELECT A PAWN:   |'),nl,
	write('|------------------|'),nl,
    write('| 2. x2            |'),nl,
	write('|------------------|'),nl,
    read(P),
    selectPawn(2, P, Pawn).

%------------------------------H vs C (easy)-------------------------------%

% checks which pawns can be played
% checkMoves_easy(+Player, +Pawn1PossibleMoves, +Pawn2PossibleMoves, -Pawn)
checkMoves_easy(Player, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], Pawn):-
    choose_move(Player, 0, Pawn), !.

checkMoves_easy(Player, [[_,0],[_,7],[0,_],[7,_]], Dest2, Pawn):-
    length(Dest2, L),
    L>0,
    choose_move(Player, 2, Pawn).

checkMoves_easy(Player, Dest1, [[_,0],[_,7],[0,_],[7,_]], Pawn):-
    length(Dest1, L),
    L>0,
    choose_move(Player, 1, Pawn).

checkMoves_easy(Player, Dest1, Dest2, Pawn):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    choose_move(Player, 0, Pawn).

% chooses the Pawn to be moved
% choose_move(+GameState, +Player, +Card, -Pawn)
choose_move(Board, 1, Card, Pawn):-
    getPosition(Board,'o1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'o2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves_easy(1, Dest1, Dest2, Pawn).

choose_move(Board, 2, Card, Pawn):-
    getPosition(Board,'x1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'x2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves_easy(2, Dest1, Dest2, Pawn).

% chooses a random Pawn
% choose_move(+Player, +OptionsAvailableCode, -Pawn)
choose_move(Player, 0, Pawn):-
    random(1,3,P),
    selectPawn(Player, P, Pawn).

choose_move(Player, P, Pawn):-
    selectPawn(Player, P, Pawn).

%------------------------------H vs C (hard)-------------------------------%

% obtains the move with the best score
% getBestMove(+GameState, ?Move, +MaxPoints, +MoveIndex, -BestScore, -BestMove)
getBestMove(_, Move, Max, 0, Max, Move):-!.
getBestMove(Board, _, Max, Length, BestLevel, BestMove):-
    value(Board, Length, Level),
    Level>Max,
    L is Length - 1,
	getBestMove(Board, Length, Level , L, BestLevel ,BestMove).

getBestMove(Board, Move, Max, Length, BestLevel, BestMove):-
    value(Board, Length, Level),
    Level=<Max,
    L is Length - 1,
	getBestMove(Board, Move, Max , L, BestLevel, BestMove).

% checks which pawns can be played and selects the best move
% checkMoves_hard(+Player, +GameState, +Pawn1PossibleMoves, +Pawn2PossibleMoves, -Pawn, -ListOfMoves, -Move, -Points)
checkMoves_hard(2, Board, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], 'x1', Moves, Move, Level):-
    value(Board, 'x1', X1),
    value(Board, 'x2', Level),
    Level>=X1,
    valid_moves(Board, [[_,0],[_,7],[0,_],[7,_]], Moves, 1),
    getBestMove(Moves, _, 0, 4, _, Move),
    !.

checkMoves_hard(2, Board, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], 'x2', Moves, Move, Level):-
    value(Board, 'x1', Level),
    value(Board, 'x2', X2),
    X2<Level, 
    valid_moves(Board, [[_,0],[_,7],[0,_],[7,_]], Moves, 1),
    getBestMove(Moves, _, 0, 4, _, Move),
    !.

checkMoves_hard(2, Board, [[_,0],[_,7],[0,_],[7,_]], Dest2, 'x2', Moves, Move, Level):-
    length(Dest2, L),
    L>0,
    valid_moves(Board, Dest2, Moves, 1),
    getBestMove(Moves, _, 0, L, Level, Move).

checkMoves_hard(2, Board, Dest1, [[_,0],[_,7],[0,_],[7,_]], 'x1', Moves, Move, Level):-
    length(Dest1, L),
    L>0,
    valid_moves(Board, Dest1, Moves, 1),
    getBestMove(Moves, _, 0, L, Level, Move).

checkMoves_hard(2, Board, Dest1, Dest2, 'x1', Moves, Move, Level):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    valid_moves(Board, Dest1, Moves, 1),
    valid_moves(Board, Dest2, Moves2, 1),
    getBestMove(Moves, _, 0, L1, Level1, Move),
    getBestMove(Moves2, _, 0, L2, Level2, _),
    value(Board, 'x1', X1),
    value(Board, 'x2', X2),
    Level is Level1 + X2,
    Lvl2 is Level2 + X1,
    Level>=Lvl2, !.

checkMoves_hard(2, Board, Dest1, Dest2, 'x2', Moves, Move, Level):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    valid_moves(Board, Dest1, Moves1, 1),
    valid_moves(Board, Dest2, Moves, 1),
    getBestMove(Moves1, _, 0, L1, Level1, _),
    getBestMove(Moves, _, 0, L2, Level2, Move),
    value(Board, 'x1', X1),
    value(Board, 'x2', X2),
    Lvl1 is Level1 + X2,
    Level is Level2 + X1,
    Lvl1<Level, !.

checkMoves_hard(1, Board, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], 'o1', Moves, Move, Level):-
    value(Board, 'o1', X1),
    value(Board, 'o2', Level),
    Level>=X1,
    valid_moves(Board, [[_,0],[_,7],[0,_],[7,_]], Moves, 1),
    getBestMove(Moves, _, 0, 4, _, Move),
    !.

checkMoves_hard(1, Board, [[_,0],[_,7],[0,_],[7,_]], [[_,0],[_,7],[0,_],[7,_]], 'o2', Moves, Move, Level):-
    value(Board, 'o1', Level),
    value(Board, 'o2', X2),
    X2<Level,
    valid_moves(Board, [[_,0],[_,7],[0,_],[7,_]], Moves, 1),
    getBestMove(Moves, _, 0, 4, _, Move),
    !.

checkMoves_hard(1, Board, [[_,0],[_,7],[0,_],[7,_]], Dest2, 'o2', Moves, Move, Level):-
    length(Dest2, L),
    L>0,
    valid_moves(Board, Dest2, Moves, 1),
    getBestMove(Moves, _, 0, L, Level, Move).

checkMoves_hard(1, Board, Dest1, [[_,0],[_,7],[0,_],[7,_]], 'o1', Moves, Move, Level):-
    length(Dest1, L),
    L>0,
    valid_moves(Board, Dest1, Moves, 1),
    getBestMove(Moves, _, 0, L, Level, Move).

checkMoves_hard(1, Board, Dest1, Dest2, 'o1', Moves, Move, Level):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    valid_moves(Board, Dest1, Moves, 1),
    valid_moves(Board, Dest2, Moves2, 1),
    getBestMove(Moves, _, 0, L1, Level1, Move),
    getBestMove(Moves2, _, 0, L2, Level2, _),
    value(Board, 'o1', X1),
    value(Board, 'o2', X2),
    Level is Level1 + X2,
    Lvl2 is Level2 + X1,
    Level>=Lvl2.

checkMoves_hard(1, Board, Dest1, Dest2, 'o2', Moves, Move, Level):-
    length(Dest1, L1),
    L1>0,
    length(Dest2, L2),
    L2>0,
    valid_moves(Board, Dest1, Moves1, 1),
    valid_moves(Board, Dest2, Moves, 1),
    getBestMove(Moves1, _, 0, L1, Level1, _),
    getBestMove(Moves, _, 0, L2, Level2, Move),
    value(Board, 'o1', X1),
    value(Board, 'o2', X2),
    Lvl1 is Level1 + X2,
    Level is Level2 + X1,
    Lvl1<Level.

% selects the Player's Pawn and the Move with the best score
%choose_move(+Player, +GameState, +Card, -Pawn, -ListOfMoves, -Move, -Points)
choose_move(2, Board, Card, Pawn, Moves, Move, Level):-
    getPosition(Board,'x1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'x2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves_hard(2, Board, Dest1, Dest2, Pawn, Moves, Move, Level).

choose_move(1, Board, Card, Pawn, Moves, Move, Level):-
    getPosition(Board,'o1', X1, Y1),
	selectCard(Card, Board, X1, Y1, Dest1),
    getPosition(Board,'o2', X2, Y2),
	selectCard(Card, Board, X2, Y2, Dest2),
    checkMoves_hard(1, Board, Dest1, Dest2, Pawn, Moves, Move, Level).
