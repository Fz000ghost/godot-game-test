extends Node2D

var accel = 0
var time = 0
var initialSpeed = 100
var speed = 0
var angVel = 0

var damage = 5

func _process(delta):
	speed = accel * time + initialSpeed
	position += transform.x * speed * delta
	
func _on_kill_timer_timeout():
	queue_free()


func _on_timer_timeout():
	time += 0.01
	rotation_degrees += angVel



func _on_body_entered(body):
	if body.name == "Player":
		print("player found!")
		body.health = body.health - damage
		if body.health <= 0.0:
			body.health_depleted.emit()
		queue_free()
