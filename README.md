# PFL (Programação Funcional e em Lógica) 2023/2024

> This repository contains the practical assignments for the **`Functional and Logic Programming (PFL)`** course in the **`Bachelor in Informatics and Computing Engineering (LEIC)`** at **`FEUP (Faculdade de Engenharia da Universidade do Porto)`**, academic year 2023/2024.

## Assignments

### [P1 - Traxit (Board Game in Prolog)](./Project1)

Implementation of the **Traxit** board game in **SICStus Prolog** with a playable terminal interface. The game features a 8×8 board where players move pawns toward the center using path cards chosen by the opponent, supporting three modes: Human vs Human, Human vs Computer, and Computer vs Computer.

**Key concepts & technologies:**
- **Logic programming**: Prolog for game state representation, move validation, and game flow
- **Game AI**: Two difficulty levels — Easy (random moves) and Hard (minimax-style evaluation choosing moves that maximize own pawn scores while minimizing opponent's best response)
- **State representation**: Board as list of lists, pawns as atoms (`o1`,`o2`,`x1`,`x2`), cards as path patterns (8 cards per player)
- **Scoring zones**: 4 concentric zones (100, 50, 25, 0 pts) + 50pt bonus for both pawns in center
- **Interactive terminal UI**: Menu-driven gameplay with visual board rendering and move selection

---

### [P2 - Haskell Compiler for Imperative Language](https://github.com/AlexTrofalealeo/PFL_projectHaskell)

A **compiler** implemented in **Haskell** that translates a small imperative language (with arithmetic/boolean expressions, assignments, conditionals, and while-loops) into low-level stack-machine instructions, and simulates execution.

**Key concepts & technologies:**
- **Part 1 — Low-Level Machine Simulation**:
  - Stack machine with `Inst` type (arithmetic: `Add`, `Mult`, `Sub`; boolean: `Equ`, `Le`, `And`, `Neg`; control: `Branch`, `Loop`; memory: `Fetch`, `Store`, `Push`)
  - `run` function executing `(Code, Stack, State)` tuples recursively with pattern matching
  - Stack (`[StackType]`) holds `Int`, `TT`, `FF`; State is variable bindings `[(String, StackType)]`
- **Part 2 — Compiler**:
  - AST types: `Aexp` (arithmetic), `Bexp` (boolean), `Stm` (statements: `Assign`, `Seq`, `If`, `While`)
  - `compA` / `compB` compile expressions to stack instructions (postfix order)
  - `compile` translates statements to `Code` (list of `Inst`)
- **Parser & Lexer**:
  - `lexer` tokenizes source strings handling operators, keywords, parentheses, precedence
  - `parse` builds `[Stm]` AST via recursive descent with operator precedence for `Aexp`/`Bexp`
- **Test suite**: Assembler tests (factorial, fibonacci-style loops) and parser tests (conditionals, precedence, sequencing)

---
