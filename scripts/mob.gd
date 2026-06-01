extends CharacterBody2D

#Calculations to move to player
#Player reference
@onready var player = get_node("/root/Game/Player")
var speed = 100
var health = 3

func _ready() -> void:
	%Slime.play_walk()
	

#physics process 
func _physics_process(_delta: float) -> void:
	#calculated direction to a point (player)
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()

func take_damage(dmg):
	health -= dmg
	%ProgressBar.value = health
	%Slime.play_hurt()
	if health <= 0:
		queue_free()
		const SMOKE_SCENE = preload("res://smoke_explosion/smoke_explosion.tscn")
		var smoke = SMOKE_SCENE.instantiate()
		get_parent().add_child(smoke) #A way to produce explosion without it disappearing like the slime by making it a sibling of mob.
		smoke.global_position = global_position
