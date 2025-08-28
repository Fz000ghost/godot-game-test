extends Area2D

var bulletSpeed = 1000
var travelDistance = 0
var reach = 1200

func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * bulletSpeed * delta
	
	travelDistance += bulletSpeed*delta
	if travelDistance > reach:
		queue_free()
	
func _on_body_entered(body):
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage()
