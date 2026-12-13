extends Control
# Créditos: suben por la pantalla y al terminar vuelven al menú.

const MENU := "res://Scenes/MENU.tscn"
const DURACION := 18.0  # segundos

const TEXTO := """THE LAST STONE

Basado en
La leyenda de Cantuña
y el Atrio de la Iglesia de San Francisco


Integrantes
Juan Zambrano (Capitán)
Josue Jordan
Hillary Villon
Juan Balón


Ingeniera
Fanny Cisneros


PyWeekend N°19
ESPOL


¡Gracias por jugar!"""

func _ready() -> void:
	add_to_group("sin_inventario")
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var pantalla := get_viewport_rect().size

	var fondo := ColorRect.new()
	fondo.color = Color("05041dff")
	fondo.size = pantalla
	add_child(fondo)

	var label := Label.new()
	label.text = TEXTO
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", int(pantalla.y / 22.0))
	label.add_theme_color_override("font_color", Color("#FFC857"))
	label.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(label)
	label.size = Vector2(pantalla.x, label.get_minimum_size().y)
	label.position = Vector2(0, pantalla.y)

	var subida := create_tween()
	subida.tween_property(label, "position:y", -label.size.y, DURACION)
	subida.finished.connect(_volver_al_menu)

func _volver_al_menu() -> void:
	if GameState.has_method("reiniciar"):
		GameState.reiniciar()
	get_tree().change_scene_to_file(MENU)
