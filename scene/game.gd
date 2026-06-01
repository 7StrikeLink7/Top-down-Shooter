extends Node2D
func spawn_mob():
	#create instance (drag mob scene)
	var new_mob = preload("res://scene/mob.tscn").instantiate()
	#generate position - generate random num between 0 and 1
	%PathFollow2D.progress_ratio = randf()
	new_mob.global_position = %PathFollow2D.global_position
	add_child(new_mob) #Adds to game node.
	
func _ready() -> void:
	pass


func _on_timer_timeout() -> void:
	spawn_mob()
