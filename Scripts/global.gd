extends Node

var doors = 0
var anamolies = 0
var variant = 0
var current_doors = 0

func _process(_delta: float) -> void:
	if(current_doors < doors):
		current_doors = doors
		variant = round(randf_range(0, 8))
		print(variant)
	elif(doors == 0):
		variant = 0
		current_doors = 0
