extends Area2D

@export var label : Label
var inside = false

func _process(_delta: float) -> void:
	if(inside):
		if(Input.is_action_just_pressed("Select")):
			Global.doors += 1
			if(Global.anamolies <= 0):
				Global.doors = 0
				Global.anamolies = 0
				get_tree().change_scene_to_file("res://Scenes/main_hallway.tscn")
				
			elif(Global.doors == 8):
				get_tree().change_scene_to_file("res://Scenes/outro_scene.tscn")
			else:
				Global.anamolies = 0
				get_tree().change_scene_to_file("res://Scenes/main_hallway.tscn")
				

func _on_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("player")):
		inside = true
		label.show()

func _on_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("player")):
		inside = false
		label.hide()
