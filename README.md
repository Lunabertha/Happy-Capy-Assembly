# Happy-Capy-Assembly 🐾

A 2D capybara platformer game built entirely in **MIPS Assembly**, without a game engine or high-level programming language.

Help Capy navigate platforms, climb ladders, avoid water, and collect cakes! Unlock special abilities to reach difficult areas and collect five cakes to win.

## Gameplay Demo

[Watch the gameplay demonstration](https://drive.google.com/drive/folders/1iG78xEdQbKoJkg6ZB8fxMKNJ-ryWkajc?usp=sharing)

## Features

- **Custom graphics:** Pixel-based character design, platforms, caves, ladders, and environmental obstacles.
- **Physics system:** Gravity, vertical velocity, jumping, and platform collision detection.
- **Collectibles:** Seven cakes scattered throughout the map, with a dynamic score bar and character colour changes.
- **Double jump:** Unlock the ability to jump twice by collecting a purple power-up.
- **Jetpack:** Temporary flight inspired by *Jetpack Joyride*.
- **Game states:** Custom victory and game-over screens.
- **Keyboard interaction:** Real-time input through memory-mapped I/O.

## Controls

| Key | Action |
|---|---|
| `A` | Move left |
| `D` | Move right |
| `K` | Jump / Double jump when unlocked |
| `W` | Activate jetpack when unlocked |
| `R` | Restart routine |
| `Q` | Quit game |

## Technical Implementation

The entire game is implemented in a single `.asm` file, including rendering, physics, input handling, collision detection, and game logic.

- **Framebuffer rendering:** Direct memory manipulation to render graphics using calculated pixel addresses.
- **Memory-mapped I/O:** Keyboard input processing through hardware-mapped registers.
- **Collision detection:** Axis-aligned bounding box (AABB) checks for collectible interactions.
- **Game loop:** Continuous input processing, physics updates, collision checks, and screen rendering.
- **Memory management:** Word-aligned data structures, pointer arithmetic, register manipulation, and stack operations.
- **State management:** Tracking player position, velocity, score, health, power-ups, and jump limits.

## How to Run

1. Open the `.asm` file in the MARS MIPS Simulator.
2. Navigate to **Tools → Bitmap Display**.
3. Configure the display using the following settings:

| Setting | Value |
|---|---|
| Unit width | 4 pixels |
| Unit height | 4 pixels |
| Display width | 512 pixels |
| Display height | 256 pixels |
| Base address | `0x10008000 ($gp)` |

4. Connect the Bitmap Display to MIPS.
5. Open **Tools → Keyboard and Display MMIO Simulator** and connect it to MIPS.
6. Assemble and run the program.
7. Enter keyboard commands through the MMIO Simulator to play.

## Technologies

- MIPS Assembly
- MARS MIPS Simulator
- Memory-mapped I/O
- Bitmap Display
- Low-level graphics programming

## Project Background

Developed as a final project for CSCB58 – Computer Organization at the University of Toronto Scarborough, Winter 2025.

The project explores how interactive software can be built from fundamental computer architecture concepts, implementing game mechanics directly through assembly instructions, registers, and memory operations.

Because even capybaras deserve their own video game. 🐾
