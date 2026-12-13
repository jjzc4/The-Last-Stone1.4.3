extends StaticBody2D

@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact
	
func _on_interact():
	print("Peleando contra los diablillos")
	get_tree().change_scene_to_file("res://Scenes/minijuegodiablillos.tscn")
