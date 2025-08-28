extends CharacterBody2D

var speed = 250


func _physics_process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * speed
	move_and_slide()
	
	$MagicCircleWhite.rotate(0.01)
