extends Node2D

@export var nombre: String = "Aldeano"
@export var lineas: Array[String] = ["Las noches de este pueblo suelen ser aterradoras.",
"Dicen que el agua bendecida en el pozo protege de todo mal."]
@onready var interactable: Area2D = $interactable

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact():
	Dialogo.mostrar(nombre, lineas)
