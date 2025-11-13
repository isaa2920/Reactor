extends Area2D

var parent:CharacterBody2D
var pickup: CharacterBody2D
@export var pickupAnchor:Node2D
@export var pickupTarget:Node2D
var lettingGoFromPickup = false

func _ready() -> void:
	parent = get_parent()

func _physics_process(_delta: float) -> void:
	monitoring = true
	
	#handle target
	pickupAnchor.look_at(get_global_mouse_position())
	
	#handle pickup
	if(Input.is_action_pressed("pickup")):
		if(pickup != null):
			lettingGoFromPickup = true
			
			pickup.set_collision_layer_value(1, false)
			
			pickup.incapacitated = true
			var interpolatedPosition = pickup.position.lerp(pickupTarget.global_position, .1)
			pickup.position = interpolatedPosition
	else:
		if(lettingGoFromPickup == true):
			monitoring = false
			lettingGoFromPickup = false
			
			pickup.set_collision_layer_value(1, true)
			
			pickup.incapacitated = false
			pickup = null

func item_in(body: Node2D) -> void:
	pickup = body
