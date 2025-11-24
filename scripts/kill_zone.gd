extends Area2D

# add signal
@onready var timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	# body - the body that entered, here onlyplayer
	print("You died!!")
	Engine.time_scale = 0.5
	## Player sprite is still visible, only the collision body is freed. this means that
	## the player collision body will disapper
	## this implies player fill fall down
	body.get_node("CollisionShape2D").queue_free()
	timer.start()
	
	


func _on_timer_timeout() -> void:
	# Restart Game
	get_tree().reload_current_scene()
	print("Started again")
	Engine.time_scale = 1
