class_name Player extends CharacterBody2D

var cardinalDirection : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]

signal DirectionChanged(newDirection : Vector2)
@onready var state_machine : PlayerStateMachine = $StateMachine

@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var sprite : Sprite2D = $Sprite2D

func _ready():
	state_machine.Initialize(self)

func _process(delta):
	direction = Vector2(
		Input.get_axis("left","right"),
		Input.get_axis("up","down")
	).normalized()

func _physics_process(delta):
	move_and_slide()

func setDirection() -> bool:
	if direction == Vector2.ZERO:
		return false
	
	var directionID : int = int( round((direction + cardinalDirection * 0.1).angle() / TAU * DIR_4.size()) )
	var newDirection = DIR_4[directionID]
	
	if newDirection == cardinalDirection:
		return false
	
	cardinalDirection = newDirection
	DirectionChanged.emit(newDirection)
	# for change side like left and right
	sprite.scale.x = -1 if cardinalDirection == Vector2.LEFT else 1
	return true

func updateAnimation(state : String) -> void:
	animation_player.play(state + "_" + animeDirection())

func animeDirection() -> String:
	if cardinalDirection == Vector2.DOWN:
		return "down"
	elif cardinalDirection == Vector2.UP:
		return "up"
	else :
		return "side"
