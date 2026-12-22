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

## How to run

1. Open `butterfly_effect.asm` in EMU8086.
2. Click **compile**, then **emulate**.
3. Set the step delay to 0, click **run**, and press a digit such as 3.

## Files

- `butterfly_effect.asm` – the assembly program
- `docs/` – proposal, report and diagrams
- `web/index.html` – a small web demo of the same idea

## Example result

Start digit 3 (A = 0.3000, B = 0.3001): the difference doubles each step
(1, 2, 4, 8 … 2048), then folds back, and the largest difference is 4576.
A gap of 0.0001 grew to about 0.46.

## Concepts used

Arrays, procedures, stack (PUSH/POP), loops, conditional jumps, arithmetic (ADD, SUB, MUL, DIV, NEG) and DOS interrupts (INT 21h).

## Team

- Alishba Fatima (F2025CS002)
- Soban Ejaz (F2025CS008)
- Abdullah Iftikhar (F2025CS012)
- Abdullah Zafar (F2025CS014)
- Rehab Tariq (F2025CS035)
