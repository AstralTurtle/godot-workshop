extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print('t')
	body_entered.connect(_on_hit)


func _on_hit(body: Node2D):
	print("h")
	if body is Player:
		var player: Player = body
		
		Player.team_scores[player.team] += 1
		print(Player.team_scores)

		var label: Label = %Label
		label.text = "Team 0: %i" % Player.team_scores[0]
		var label2: Label = %Label2
		label2.text = "Team 1: %i" % Player.team_scores[1]


	queue_free()
