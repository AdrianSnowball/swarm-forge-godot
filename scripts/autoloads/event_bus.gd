extends Node
## Global event bus for decoupled communication between systems.
## Prefer this over direct node references between unrelated systems.

# Player events
signal player_spawned(player: Node)
signal player_died(player: Node)
signal player_health_changed(current: float, maximum: float)

# Game flow events
signal level_started(level_name: String)
signal level_completed(level_name: String)

# UI events
signal score_changed(new_score: int)
signal notification_requested(message: String, duration: float)
