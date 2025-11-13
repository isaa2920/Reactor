extends Camera2D

@export var locked:bool = false

@export var playerBody:CharacterBody2D
@export var lookAhead = 0.25
@export var lookAheadSensitivity = Vector2(250,1500)

func _physics_process(_delta: float) -> void:
	if(locked == false):
		if(abs(playerBody.velocity.x) > lookAheadSensitivity.x):
			position.x = playerBody.position.x + playerBody.velocity.x * lookAhead
		if(abs(playerBody.velocity.y) > lookAheadSensitivity.y):
			position.y = playerBody.position.y + playerBody.velocity.y * lookAhead
