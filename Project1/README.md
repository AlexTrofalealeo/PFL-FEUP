# Traxit

## Identificação
* **Jogo:** Traxit
* **Grupo:** Traxit_5
* **Estudante:** Alexandre Henrique Silva dos Santos (up202108671) 
    * **Contribuição:** 100%

## Execução
1. Abrir SICStus Prolog 4.8
2. Consultar main.pl
3. Para começar o jogo escrever `play.`

## Descrição do jogo
Traxit é um jogo de tabuleiro em que o objetivo é tentar ter os peões o mais perto possível do centro do tabuleiro. Nesta versão cada jogador tem 2 peões e 8 cartas com diferentes caminhos que terão de escolher para movimentar os peões do adversário. Cada jogador tem então que movimentar um dos seus peões de acordo com o caminho da carta que o adversário escolheu, podendo rodá-la livremente de modo a obter diferentes resultados, desde que o caminho não intersete nenhum outro peão ou saia fora do tabuleiro. Sempre que não existam movimentos possíveis, um dos peões terá de ser colocado na zona mais exterior do tabuleiro.  
Existem 4 zonas diferentes no tabuleiro. As quatro posições centrais são as mais valiosas, com valor de 100pts, depois as posições em volta delas valem 50pts, as seguintes valem 25pts e as posições mais exteriores do tabuleiro valem 0pts.  
A cada duas rodadas, é contabilizado o número de pontos de acordo com as posições dos peões de cada jogador. Além disso, ao fim de cada rodada se um jogador conseguir ter os dois peões na zona central ganha um bónus de 50pts. No final do jogo, o jogador com maior pontuação é o vencedor.

**Links:**
* https://boardgamegeek.com/boardgame/392652/traxit
* https://www.youtube.com/watch?v=DjWW5zw4Wio

## Lógica do jogo

### Representação do estado do jogo
O tabuleiro é representado através de uma lista de listas, com cada uma das listas interiores a representar uma linha.  
As cartas são representadas através de uma lista de números, cada um representando uma carta.  
`o1,o2` - peões do jogador 1  
`x1,x2` - peões do jogador 2

**Ex.:**
* Estado inicial
```
Board=[[0,0,'o1',0,0,'o2',0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,'x1',0,0,'x2',0,0]].
```
```
CardsPlayer1=[1,2,3,4,5,6,7,8].
```
```
CardsPlayer2=[1,2,3,4,5,6,7,8].
```

* Estado intermédio
```
Board=[[0,0,0,0,0,'0,0,0],
	[0,0,'o1',0,0,0,0,0],
	[0,0,0,0,0,'x1',0,0],
	[0,0,0,0,'o2',0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,'x2',0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0]].
```
```
CardsPlayer1=[2,5,6,8].
```
```
CardsPlayer2=[4,6,7,8].
```

* Estado final
```
Board=[[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0],
	[0,0,0,0,'o2',0,0,0],
	[0,0,0,0,'o1',0,0,0],
	[0,0,'x2',0,0,0,0,0],
	[0,'x1',0,0,0,0,0,0],
	[0,0,0,0,0,0,0,0]].
```
```
CardsPlayer1=[].
```
```
CardsPlayer2=[].
```
### Visualização do estado do jogo
Depois de iniciar o jogo com `play.` é imprimido um menu com os vários modos de jogo (Humano vs Humano, Humano vs Computador, Computador vs Computador) em que depois de selecionar um deles, dependendo da escolha, pode ser pedido o nível de dificuldade (1-fácil, 2-difícil) e depois inicia-se o jogo.

* Menu
```

| ?- play.
|==========================|
|          Traxit          |
|--------------------------|
| 1. Human vs Human        |
| 2. Human vs Computer     |
| 3. Computer vs Computer  |
| 0. Quit                  |
|==========================|
Enter a number(with an end point):
|: 2.
You chose Human vs Computer
Select the level (1-easy, 2-hard):
|: 
```

* Estado inicial
```

|-------------------------------|
|   |   | o1|   |   | o2|   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | x1|   |   | x2|   |   |
|-------------------------------|

 __________________
| PLAYER ONE TURN: |
|__________________|

|-------| |-------| |-------| |-------| |-------| |-------| |-------| |-------| 
| | | | | | | | | | | | | | | |*|*|*|*| |*|*|*|*| | | | | | | | | | | | |*| | | 
|-------| |-------| |-------| |-------| |-------| |-------| |-------| |-------| 
| |*|*| | |*|*|*|*| |*|*|*| | | | | |*| |*| | |*| | | | |*| | |*| | | | | |*| | 
|-------| |-------| |-------| |-------| |-------| |-------| |-------| |-------| 
| | | | | | | | | | | | | | | | | | |*| | | | | | |*|*|*|*| |*| |*| | | | | |*| 
|-------| |-------| |-------| |-------| |-------| |-------| |-------| |-------| 
    ^         ^         ^         ^         ^         ^         ^         ^  
    1         2         3         4         5         6         7         8     
```

* Estado intermédio
```

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | o1|   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   | x1|   |   |
|-------------------------------|
|   |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   | x2|   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|

 __________________
| PLAYER ONE TURN: |
|__________________|

|-------| |-------| |-------| |-------| 
| | | | | |*|*|*|*| | | | | | | |*| | | 
|-------| |-------| |-------| |-------| 
|*|*|*|*| |*| | |*| | | | |*| | | |*| | 
|-------| |-------| |-------| |-------|
| | | | | | | | | | |*|*|*|*| | | | |*| 
|-------| |-------| |-------| |-------|
    ^         ^         ^         ^      
    2         5         6         8

```

* Estado final
```

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   | o1|   |   |   |
|-------------------------------|
|   |   | x2|   |   |   |   |   |
|-------------------------------|
|   | x1|   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|


```
### Jogadas
De acordo com a carta recebida do adversário, o jogador tem algumas jogadas possíveis que, após escolha do peão, aparecerão no tabuleiro numeradas.

```

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   | o1|   |   |   |
|-------------------------------|
|   |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | x2|   |   |   |   |   |
|-------------------------------|
|   | x1|   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|

 __________________
| PLAYER ONE TURN: |
|__________________|

Selected card:
|-------| 
| | | | | 
|-------|
| |*| | |
|-------|
|*| |*| | 
|-------|

|------------------|
| SELECT A PAWN:   |
|------------------|
| 1. o1            |
| 2. o2            |
|------------------|
|: 1.

|-------------------------------|
|   |   |   |   | 4 |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | 2 |   | o1|   | 1 |   |
|-------------------------------|
|   |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   | 3 |   |   |   |
|-------------------------------|
|   |   | x2|   |   |   |   |   |
|-------------------------------|
|   | x1|   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|

 __________________
| PLAYER ONE TURN: |
|__________________|

Choose a move:
|: 3.

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   | o1|   |   |   |
|-------------------------------|
|   |   | x2|   |   |   |   |   |
|-------------------------------|
|   | x1|   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
```
No caso de um peão não ter jogadas possíveis, o menu de seleção de jogada apresentado seria diferente.
```

|------------------|
| SELECT A PAWN:   |
|------------------|
| 1. o1            |
|------------------|
```
```
|------------------|
| SELECT A PAWN:   |
|------------------|
| 2. o2            |
|------------------|
```

### Jogadas válidas
As jogadas possíveis são calculadas de acordo com a posição do peão e com o caminho atribuído pela carta escolhida pelo adversário. A jogada só é válida se o caminho a percorrer não passar por cima de outro peão nem sair fora do tabuleiro. O caminho pode ser rodado livremente portanto uma carta pode ter um mesmo destino mas passando por posições diferentes.
```
Selected card:
|-------| 
| |*| | | 
|-------|
| | |*| |
|-------|
| | | |*| 
|-------|

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | o1|   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   | x1|   |   |
|-------------------------------|
| 1 |   |   |   | o2|   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | x2|   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|

 __________________
| PLAYER ONE TURN: |
|__________________|

Choose a move:
|: 
```
Nesta situação o peão `o1` só tem uma jogada possível em vez de quatro pois as outras opções intersetavam outros peões ou saiam do tabuleiro.

### Final do jogo
No final da última ronda é feita a contabilização final dos pontos e o jogador com maior pontuação é o vencedor.

```

                                       _______________________
                                      |                       |
                                      |        POINTS:        |
                                      |_______________________|
                                       Player 1: 600
                                       Player 2: 300

|===================================|
| PLAYER 1 WINS!                    |
|===================================|
```

### Avaliação do estado do jogo
A cada duas rondas é contabilizada a pontuação de cada peão. De acordo com a sua posição, cada peão pode ter uma pontuação de 0, 25, 50 ou 100 pontos e somando a pontuação dos peões de cada jogador obtém-se a pontuação da rodada que é depois adicionada à pontuação total.  
Além disso, no final de cada rodada, se ambos os peões de um jogador estiverem na zona central, isto é, na zona de 100pts, é adicionado um bónus de 50pts ao jogador.

```
                                       _______________________
                                      |                       |
                                      |        POINTS:        |
                                      |_______________________|
                                       Player 1: 75
                                       Player 2: 75

===============================================ROUND 3===============================================

|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   | o1|   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   | o2|   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   | x2|   |   |
|-------------------------------|
|   |   | x1|   |   |   |   |   |
|-------------------------------|
|   |   |   |   |   |   |   |   |
|-------------------------------|
```

### Jogadas do computador
As jogadas do computador dependem do nível escolhido:
* No nível 1, ou seja, nível fácil, o computador escolhe aleatoriamente a sua jogada.
* No nível 2, ou seja, nível difícil, o computador procura todas as jogadas possíveis e escolhe a mais conveniente. No caso de movimentos de peão, a jogada escolhida será sempre a que soma maior número de pontos entre os peões. Na escolha de carta, a carta escolhida será sempre a carta em que a melhor jogada possível do adversário tenha a menor pontuação.


## Conclusões
Por ser uma linguagem de programação nova, há sempre um tempo de adaptação, mas considero a elaboração deste trabalho uma experiência positiva pois a programação lógica ajudou-me a ter outras formas de raciocinar e resolver problemas, principalmente com o uso da recursão.  
As poucas informações acerca do jogo e as limitações da linguagem, no sentido em que noutras linguagens de programação a resolução de alguns problemas seria mais fácil, foram as principais barreiras na resolução do projeto.  
Nesta versão optei por implementar apenas 8 cartas por jogador em vez das tradicionais 16, o que acaba por ser uma limitação mas globalmente estou satisfeito com o trabalho e com os conhecimentos dele obtido.

## Bibliografia
https://sicstus.sics.se/