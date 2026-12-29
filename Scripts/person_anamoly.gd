extends CharacterBody2D

const SPEED = 300.0

func _ready() -> void:
	hide()
	if(Global.variant == 3 or Global.variant == 7):
		show()
		Global.anamolies += 1
	else:
		queue_free()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = -1 * SPEED
	move_and_slide()
