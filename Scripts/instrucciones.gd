extends Area2D

@export var lineas: Array[String] = [
	"WASD para moverte",
	"Espacio para interactuar",
	"Enter para abrir el inventario"
]
@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact() -> void:
	Dialogo.mostrar("Cartel", lineas)
