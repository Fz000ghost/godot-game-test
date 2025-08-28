extends CharacterBody2D

@onready var spriteUp = load("res://Assets/witch_back_white.png")
@onready var spriteDown = load("res://Assets/witch_front_white.png")
@onready var spriteLeft = load("res://Assets/witch_left_white.png")
@onready var spriteRight = load("res://Assets/witch_right_white.png")


signal health_depleted

var speed = 250
var health = 100.0

func _physics_process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction * speed
	move_and_slide()
	$Sprite2D/MagicCircle.rotate(0.01)
	
	const damage_rate = 10
	var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	if overlapping_mobs.size() > 0:
		health -= damage_rate * overlapping_mobs.size() * delta
		if health <= 0.0:
			health_depleted.emit()
			
	if health > 100.0:
		health = 100
	%ProgressBar.value = health
	
	var look_angle = get_angle_to(get_global_mouse_position())
	if (look_angle < -PI/4 and look_angle > -3*PI/4):
		$Sprite2D.texture = spriteUp
	elif (look_angle < 3*PI/4 and look_angle > PI/4):
		$Sprite2D.texture = spriteDown
	elif (abs(look_angle) > 3*PI/4):
		$Sprite2D.texture = spriteLeft
	elif (abs(look_angle) < PI/4):
		$Sprite2D.texture = spriteRight
