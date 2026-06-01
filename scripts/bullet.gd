extends Area2D


#var travelled_distance = 0
@export var travelled_distance : float #0
@export var SPEED : float #1000
@export var RANGE : float #1200
@export var DMG : float #1

func _physics_process(delta: float) -> void:
	var direction = Vector2.RIGHT.rotated(rotation) 
	position += direction * SPEED * delta
	#limit range
	travelled_distance += SPEED * delta
	if travelled_distance > RANGE:
		queue_free() #destroy itself
	


func _on_body_entered(body: Node2D) -> void:
	queue_free() 
	if body.has_method("take_damage"):
		body.take_damage(DMG)
