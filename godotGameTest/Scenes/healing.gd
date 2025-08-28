extends CharacterBody2D

@onready var player = $"/root/Game/Player"

var speed = 250


func _physics_process(delta):
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()



func _on_area_2d_body_entered(player):
	get_node("/root/Game/Player").health += 5
	queue_free()
