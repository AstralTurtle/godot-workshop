extends CharacterBody2D
class_name Player

const SPEED = 300.0

@export var team: int = 0

static var team_scores: Array[int] = [0, 0]

var pos: float

func _ready():
	pos = position.y

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left" + str(team), "right" + str(team))
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	position.y = pos
	move_and_slide()
