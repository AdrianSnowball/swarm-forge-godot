class_name StateMachine
extends Node
## Generic finite state machine. Add State children to define behavior.

signal state_changed(old_state: State, new_state: State)

@export var initial_state: State

var current_state: State


func _ready() -> void:
	for child in get_children():
		if child is State:
			child.state_machine = self
	if initial_state:
		current_state = initial_state
		current_state.enter()


func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)


func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)


func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)


func transition_to(target_state: State) -> void:
	if target_state == current_state:
		return
	var old_state := current_state
	current_state.exit()
	current_state = target_state
	current_state.enter()
	state_changed.emit(old_state, current_state)
