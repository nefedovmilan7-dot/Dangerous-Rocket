extends Area2D

signal hit_player

@export var fall_speed := 300.0
@export var spin_speed := 5.0

func _physics_process(delta: float) -> void:
	position.y += fall_speed * delta
	rotation += spin_speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Rocket":
		hit_player.emit()
		queue_free()
