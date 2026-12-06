extends CanvasLayer
## Barra de inventario: se redibuja sola cada vez que cambia el Autoload.

const TAMANO_RANURA := Vector2(28, 28)

@onready var contenedor: MarginContainer = $MarginContainer
@onready var ranuras: HBoxContainer = $MarginContainer/Ranuras


func _ready() -> void:
	contenedor.visible = false
	Inventario.inventario_cambiado.connect(_actualizar)
	_actualizar()


## Abre/cierra el inventario con la acción "inventario" (Enter).
## Se usa _unhandled_input para que un diálogo pueda consumir Enter primero.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventario"):
		contenedor.visible = not contenedor.visible
		get_viewport().set_input_as_handled()


func _actualizar() -> void:
	for hijo in ranuras.get_children():
		hijo.queue_free()

	if Inventario.items.is_empty():
		var vacio := Label.new()
		vacio.text = "Inventario vacío"
		ranuras.add_child(vacio)
		return

	for id: String in Inventario.items:
		ranuras.add_child(_crear_ranura(id, Inventario.items[id]))


func _crear_ranura(id: String, cantidad: int) -> Control:
	var datos: Dictionary = Inventario.DATOS_ITEMS[id]

	var ranura := PanelContainer.new()
	ranura.custom_minimum_size = TAMANO_RANURA
	ranura.tooltip_text = datos["nombre"]
	ranura.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	if ResourceLoader.exists(datos["icono"]):
		var icono := TextureRect.new()
		icono.texture = load(datos["icono"])
		icono.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icono.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		ranura.add_child(icono)
	else:
		var texto := Label.new()
		texto.text = datos["abrev"]
		texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		texto.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		ranura.add_child(texto)

	if cantidad > 1:
		var etiqueta := Label.new()
		etiqueta.text = str(cantidad)
		etiqueta.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		etiqueta.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		ranura.add_child(etiqueta)

	return ranura
