extends Node2D
## Objeto del suelo que se recoge con la tecla de interacción (Espacio).
## Usa el mismo nodo "interactable" que el cartel.

## Debe coincidir con una clave de Inventario.DATOS_ITEMS
@export var item_id: String = "pieza_cruz"

@onready var interactable: Area2D = $interactable


func _ready() -> void:
	assert(Inventario.DATOS_ITEMS.has(item_id), "item_id inválido: %s" % item_id)
	interactable.interact_name = "Recoger " + Inventario.DATOS_ITEMS[item_id]["nombre"]
	interactable.interact = _on_interact


func _on_interact() -> void:
	if Inventario.agregar(item_id):
		print("Recogido: ", item_id)
		queue_free()
	else:
		print("Ya llevas el máximo de: ", item_id)
