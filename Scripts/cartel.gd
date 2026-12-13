extends StaticBody2D

@export var lineas: Array[String] = [
	"Atrio de San Francisco, obra en construcción.",
	"Dicen que lo que lleva el signo de la cruz queda oculto al maligno."
]
@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact() -> void:
	Dialogo.mostrar("Cartel", lineas)
