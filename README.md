# 16-bit x86 Assembly DOS Maze Game

A retro, low-level 2D maze game written in **16-bit x86 Assembly language (Intel syntax)** using the **NASM** compiler. The game runs within a real-mode environment via **DOSBox**, utilizing bare-metal programming concepts to interact directly with hardware components, interrupt controllers, and video memory without operating system abstractions.

---

## Technical Highlights & Architecture

*   **Direct Memory-Mapped Video I/O:** Bypasses traditional DOS/BIOS interrupts for rendering. Graphics, map structures, and the player entity are drawn by directly writing character and color attribute bytes into the VGA text mode video segment memory located at address `0xB800`.
*   **Custom Keyboard ISR (`INT 9h` Override):** Hooks into the Interrupt Vector Table (IVT) to intercept hardware keyboard inputs directly from the I/O port data register (`0x60`). It processes real-time scancodes for non-blocking player movement control and sends manual End-of-Interrupt (EOI) signals to the Programmable Interrupt Controller (PIC).
*   **Asynchronous Game Loop & Timer ISR (`INT 8h` Override):** Overrides the system hardware timer interrupt to regulate player velocity and clock ticks independently of game loop execution speeds.
*   **Safe System State Restoral:** Implements defensive low-level programming by caching the original segment and offset addresses of hooked interrupts, cleanly restoring them to the IVT prior to application termination (`INT 21h`) to prevent DOS environment instability.
*   **Collision Detection Matrix:** Calculates geometric coordinates by evaluating memory boundaries and destination screen attributes (`0x2220` for obstacles, `0x4420` for the target zone), executing precise logic routines for win/loss evaluations.

---

## Game Rules
*   **Objective:** Navigate your player avatar (`*`) to the red destination tile at the top-left corner of the viewport.
*   **Obstacles:** Avoid colliding with any green/cyan wall structures plotted throughout the grid coordinates.
*   **Controls:** Use the keyboard Arrow Keys to guide the direction of the automated system-ticked player movement matrix.

---

## Execution & Compilation Instructions

### Prerequisites
1. Download and install **DOSBox**.
2. Download the **NASM Compiler** executable (`nasm.exe`).

### Building from Source
1. Compile the assembly source code into a executable DOS binary format (`.COM`) using NASM:
```bash
   nasm -f bin maze.asm -o maze.com
