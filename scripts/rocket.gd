extends CharacterBody2D

@export var speed := 400.0
@export var max_tilt_degrees := 20.0
@export var turn_speed := 10.0

@onready var pivot: Node2D = $Pivot

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	
	velocity.x = direction * speed
	
	var target_rotation := direction * deg_to_rad(max_tilt_degrees)
	pivot.rotation = lerp_angle(pivot.rotation, target_rotation, turn_speed * delta)
	
	move_and_slide()
