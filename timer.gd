extends Timer

@export var candy: PackedScene
@export var spawn_boundaries = [0, 1000]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	var spawned = candy.instantiate()
	(spawned as Node2D).scale = Vector2(0.25, 0.25)
	get_tree().root.get_node("Node2D").add_child(spawned)
	spawned.position = Vector2(randf_range(spawn_boundaries[0], spawn_boundaries[1]), 0)
