class_name PlayerStateMachine extends Node

var states : Array[State]
var prevState : State
var currentState : State

func _ready():
	process_mode = Node.PROCESS_MODE_DISABLED

func _process(delta):
	ChangeState(currentState.Process(delta))

func _physics_process(delta):
	ChangeState(currentState.Physics(delta))

func _unhandled_input(event):
	ChangeState(currentState.HandleInput(event))

func Initialize(_player : Player) -> void:
	states = []
	for c in get_children():
		if c is State:
			states.append(c)
	
	if states.size() > 0:
		states[0].player = _player
		ChangeState(states[0])
		process_mode = Node.PROCESS_MODE_INHERIT

func ChangeState(newState : State) -> void:
	if newState == null || newState == currentState:
		return
	
	if currentState:
		currentState.Exist()
	
	prevState = currentState
	currentState = newState
	currentState.Enter()

