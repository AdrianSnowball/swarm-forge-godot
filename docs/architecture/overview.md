# Architecture Overview

## Directory Layout

```
scenes/
  ui/            UI screens and HUD elements
  world/         Level scenes, tilemaps, environments
  entities/      Player, enemies, NPCs, interactables

scripts/
  autoloads/     Singletons (GameManager, EventBus)
  systems/       Reusable systems (StateMachine, State)
  components/    Composable node components (HealthComponent)
  resources/     Custom Resource scripts

resources/       Shared resource instances (.tres files)
assets/          Art, audio, fonts, shaders
tests/           Mirrors source structure for test scenes and scripts
docs/            Architecture decisions and design notes
```

## Core Systems

### GameManager (Autoload)
Manages game lifecycle states: MENU, PLAYING, PAUSED, GAME_OVER.
Emits `state_changed` signal on transitions.

### EventBus (Autoload)
Global signal hub for decoupled communication. Systems connect to EventBus
signals rather than holding direct references to each other.

### StateMachine + State
Generic FSM pattern. Add a StateMachine node with State children to any
entity that needs behavioral states (idle, walk, attack, etc.).

### HealthComponent
Composable health node. Attach to any entity that takes damage. Emits
`health_changed` and `died` signals.

## Design Principles
- Composition over inheritance: build entities from component nodes.
- Signals over direct references: use EventBus for cross-system communication.
- Static typing everywhere: all variables, parameters, and return types annotated.
- Shallow scene trees: keep node hierarchies flat where possible.
