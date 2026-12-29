extends Node2D

@export var audio : AudioStreamPlayer
var anamoly = false

func _ready() -> void:
	if(Global.variant == 5):
		Global.anamolies += 1
		anamoly = true
	if(anamoly):
		audio.play()
