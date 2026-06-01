extends Area2D
class_name gun 
@export var reloadTime : float 

func _ready() -> void:
	$Timer.wait_time = reloadTime

#Area 2D node used to as search area
func _physics_process(_delta: float) -> void:
	var enemy_in_range = get_overlapping_bodies()
	if enemy_in_range.size() > 0:
		var target_enemy = enemy_in_range[0] #first object in range
		look_at(target_enemy.global_position) #a function for almost all nodes

func shoot():
	const BULLET = preload("res://scene/bullet.tscn")
	#create new instances and assign pos to gun pos
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %ShootingPoint.global_position
	new_bullet.global_rotation = %ShootingPoint.global_rotation
	%ShootingPoint.add_child(new_bullet)


func _on_timer_timeout() -> void:
	shoot() #autofire
	
