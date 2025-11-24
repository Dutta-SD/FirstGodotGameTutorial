extends Area2D


# Signals -> what happens when something happens
@onready var game_manager: Node = %GameManager


func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	# Changed the coin layer in collision. Mask is 2, player is in layer 2
	# remove the coin after it is collected
	queue_free()
