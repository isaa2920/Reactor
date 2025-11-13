extends CharacterBody2D

@export var incapacitated:bool = false

func _physics_process(delta: float) -> void:
	if(not is_on_floor() and not incapacitated):
		velocity += get_gravity() * delta

	move_and_slide()


func player_detected(_body: Node2D) -> void:
	var dir = sign(position.x - _body.position.x)
	velocity.x += 175 * dir

func player_out_detected(_body: Node2D) -> void:
	velocity.x = 0
