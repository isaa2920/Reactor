extends CharacterBody2D


@export var speed = 250.0
@export var jumpVelocity = -250.0

@export var descendVelocity = Vector2(0,12)
@export var speedBuildup = 2.0
@export var friction = 2.0

var speedBuildupTime = 0
var falling = false


func _physics_process(delta: float) -> void:
	# Add the gravity and check if stopped jumping.
	if (not is_on_floor()):
		if(Input.is_action_just_released("jump") and falling == false):
			velocity.y = 0
		else:
			velocity += get_gravity() * delta
			if(velocity.y > 0):
				falling = true
				velocity += descendVelocity

	# Handle jump.
	if(is_on_floor()):
		falling = false
		if(Input.is_action_just_pressed("jump")):
			velocity.y = jumpVelocity

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if(direction):
		velocity.x = direction * speed
		velocity.x += direction * speedBuildup * speedBuildupTime
		speedBuildupTime += 1
	else:
		speedBuildupTime = 0
		velocity.x = velocity.x / friction

	move_and_slide()
