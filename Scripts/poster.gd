extends Node2D

var anamoly = false
@export var normal : Sprite2D
@export var anamolous : Sprite2D

func _ready() -> void:
	if(Global.variant == 2 or Global.variant == 6):
		anamoly = true
	
	if(anamoly):
		Global.anamolies += 1

func _process(_delta: float) -> void:
	if(anamoly):
		normal.hide()
		anamolous.show()
	else:
		normal.show()
		anamolous.hide()
