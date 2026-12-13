extends Area2D

@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact
	if GameState.pacto_visto:
		interactable.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		GameState.reloj_activo = true

func _on_interact():
	GameState.ir_al_pacto()
