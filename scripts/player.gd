extends CharacterBody2D

var health = 100.0
signal health_depleted



func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * 600 #pixels 
	move_and_slide()
	
	var ani = %HappyBoo
	
	#gets a node and can access its functions with get_node()
	if velocity.length() > 0.0 :	
		ani.play_walk_animation()
	else:
		ani.play_idle_animation()
		
	#Taking damage.
	const DAMAGE_RATE = 5.0
	var overlapping_mobs = %hurtbox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		#delta used to keep control and not reduce too much
		health -= DAMAGE_RATE * overlapping_mobs.size() * _delta
		%ProgressBar.value = health
		if health <= 0.0:
			health_depleted.emit()
		
		
	
func _on_health_depleted() -> void:
	#toggle node to be visible
	%GameOver.visible = true 
	#pause via scene tree (for all nodes)
	get_tree().paused = true
	
	
