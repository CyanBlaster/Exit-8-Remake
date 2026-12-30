extends Node2D
var anamoly = false
@export var normal : Sprite2D
@export var anamolous : Sprite2D

func _ready() -> void:
	if(Global.variant == 4):
		anamoly = true
	
	if(anamoly):
		normal.hide()
		anamolous.show()
		Global.anamolies += 1
	else:
		anamolous.hide()
		normal.show()

func _process(_delta: float) -> void:
	pass
