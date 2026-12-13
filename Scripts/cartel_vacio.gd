extends StaticBody2D

@export var lineas: Array[String] = [
	"Escenario en construcción.",
]
@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact() -> void:
	Dialogo.mostrar("Cartel", lineas)
