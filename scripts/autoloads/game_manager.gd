extends Node
## Global game state manager.
## Handles game lifecycle: menu, playing, paused, game over.

signal state_changed(old_state: GameState, new_state: GameState)

enum GameState { MENU, PLAYING, PAUSED, GAME_OVER }

var current_state: GameState = GameState.MENU


func change_state(new_state: GameState) -> void:
	var old_state := current_state
	current_state = new_state
	state_changed.emit(old_state, new_state)


func is_playing() -> bool:
	return current_state == GameState.PLAYING


func pause() -> void:
	if current_state == GameState.PLAYING:
		change_state(GameState.PAUSED)
		get_tree().paused = true


func unpause() -> void:
	if current_state == GameState.PAUSED:
		get_tree().paused = false
		change_state(GameState.PLAYING)
