extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -350.0


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# This is defualt.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# physics engine, great for physics body. 
func _physics_process(delta: float) -> void:
	# action, move left and right and jump.
	# we can use custom actions in godot for diff key bindings.
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	# Get direction, 0, 1, -1
	var direction := Input.get_axis("move_left", "move_right")
	
	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
