extends Node2D

@export_enum("caja", "casa", "arbusto") var lugar: String = "caja"
@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact

func _process(_delta):
	interactable.process_mode = Node.PROCESS_MODE_INHERIT if GameState.tiene_ladrillo else Node.PROCESS_MODE_DISABLED

func _on_interact():
	if not GameState.tiene_ladrillo:
		return
	GameState.tiene_ladrillo = false
	GameState.escondite = lugar
	get_tree().change_scene_to_file("res://Scenes/final.tscn")
