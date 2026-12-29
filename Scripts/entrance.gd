extends Area2D
@export var label : Label
var inside = false

func _process(_delta: float) -> void:
	if(inside):
		if(Input.is_action_just_pressed("Select")):
			get_tree().change_scene_to_file("res://Scenes/main_hallway.tscn")


func _on_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("player")):
		label.show()
	inside = true


func _on_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("player")):
		label.hide()
	inside = false
