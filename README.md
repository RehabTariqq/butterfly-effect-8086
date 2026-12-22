# Butterfly Effect – Chaos Theory Simulator

A COAL semester project in 8086 assembly (EMU8086).

## Idea

The Butterfly Effect means a tiny change at the start can lead to a very different result later.
The program runs two systems with the same rule, but system B starts 0.0001 higher than system A.

## The rule (Tent Map)

Numbers are whole numbers, where 10000 means 1.0.

- If x is 5000 or less: next = 2 × x
- Otherwise: next = 2 × (10000 − x)

## How it works

1. Press a digit 1–9. The start value of A is the digit × 1000 (3 means 0.3000).
2. B starts at A + 1.
3. Both systems run 20 steps. Results and differences are saved in arrays.
4. The program prints a comparison table, a star graph and the largest difference.
