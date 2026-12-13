# SwarmForge Godot

A Godot 4.3 game project powered by [SwarmForge](https://github.com/unclebob/swarm-forge) — coordinating AI agents through a structured pipeline of isolated git worktrees and tmux sessions.

## Pipeline

```
Architect --> Developer --> SDET
                 <-- (back-one defect reports)
```

| Role | Responsibility | Worktree |
|---|---|---|
| **Architect** | Scene tree design, system decomposition, signal contracts, skeleton scenes and stubs | `master` |
| **Developer** | Implementation of game logic, scene wiring, state machines, gameplay systems | `developer` |
| **SDET** | Automated tests, quality verification, type safety checks, defect reporting | `sdet` |

## Project Structure

```
scenes/
  ui/              UI screens and HUD elements
  world/           Level scenes, tilemaps, environments
  entities/        Player, enemies, NPCs, interactables
scripts/
  autoloads/       Singletons (GameManager, EventBus)
  systems/         Reusable systems (StateMachine, State)
  components/      Composable node components (HealthComponent)
  resources/       Custom Resource scripts
resources/         Shared resource instances (.tres)
assets/            Art, audio, fonts, shaders
tests/             Mirrors source structure for test scenes and scripts
docs/              Architecture decisions and design notes
swarmforge/        SwarmForge configuration, roles, constitution, and runtime scripts
```

## Core Systems

- **GameManager** — Autoload managing game lifecycle (MENU, PLAYING, PAUSED, GAME_OVER)
- **EventBus** — Autoload providing decoupled signal-based communication between systems
- **StateMachine + State** — Generic FSM pattern for entity behavior
- **HealthComponent** — Composable health node with damage, healing, and death signals

## Prerequisites

- Godot 4.3+
- `git`, `bash` (Git Bash on Windows), `tmux`, Babashka (`bb`)
- Windows Terminal (`wt.exe`) for session management on Windows
- At least one configured agent backend (`claude`, `codex`, `grok`, or `copilot`)

## Usage (Windows)

From Git Bash:

```sh
./swarm
```

Set `SWARMFORGE_TERMINAL=windows-terminal` to use Windows Terminal for agent sessions (auto-detected if `wt.exe` is on PATH).

This starts the three-role pipeline. The Architect receives tasks first, designs the structure, hands off to the Developer for implementation, who then hands off to the SDET for testing. The SDET can send defects back to the Developer via back-one propagation.
