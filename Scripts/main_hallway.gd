extends Node2D

@export var intro_text : Label
@export var tutorial_text : Label
@export var tracker_text : Label


func _process(_delta: float) -> void:
	tracker_text.text = "Exit: " + str(Global.doors)
	if(Global.doors == 0):
		intro_text.show()
		tutorial_text.show()
	else:
		intro_text.hide()
		tutorial_text.hide()
