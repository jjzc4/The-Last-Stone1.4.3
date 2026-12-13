extends CanvasLayer
# Caja de diálogo en un solo archivo. Se agrega como Autoload "Dialogo".
# Uso: Dialogo.mostrar("Nombre", ["Primera frase.", "Segunda frase."])

signal terminado

var caja: Panel
var nombre_label: Label
var texto_label: Label
var lineas: Array = []
var indice := 0
var activo := false
var frame_apertura := -1
var e := 1  # factor de tamaño según la pantalla

func _ready() -> void:
	layer = 101
	process_mode = Node.PROCESS_MODE_ALWAYS  # funciona con el juego en pausa
	# No se escala la capa: el texto se dibuja a tamaño real y sale nítido.
	var pantalla := get_viewport().get_visible_rect().size
	e = maxi(1, int(pantalla.y / 216.0))

	var estilo := StyleBoxFlat.new()
	estilo.bg_color = Color("#1A1625")
	estilo.border_color = Color("#FFC857")
	estilo.set_border_width_all(2 * e)
	estilo.set_corner_radius_all(3 * e)

	caja = Panel.new()
	caja.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	caja.add_theme_stylebox_override("panel", estilo)
	caja.position = Vector2(8 * e, pantalla.y - 66 * e)
	caja.size = Vector2(pantalla.x - 16 * e, 58 * e)
	add_child(caja)

	nombre_label = _crear_texto(Vector2(10, 4), 11, Color("#FFC857"))
	texto_label = _crear_texto(Vector2(10, 20), 10, Color("#D9D3C7"))
	texto_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	texto_label.size = Vector2(caja.size.x - 20 * e, 36 * e)
	var ayuda := _crear_texto(Vector2(caja.size.x / e - 52, 5), 7, Color("#A9A3B8"))
	ayuda.text = "Espacio >"
	caja.hide()

func _crear_texto(posicion: Vector2, tamano: int, color: Color) -> Label:
	var label := Label.new()
	label.position = posicion * e
	label.add_theme_font_size_override("font_size", tamano * e)
	label.add_theme_color_override("font_color", color)
	caja.add_child(label)
	return label

func mostrar(nombre: String, textos: Array) -> void:
	if activo or textos.is_empty():
		return
	activo = true
	lineas = textos
	indice = 0
	frame_apertura = Engine.get_process_frames()
	nombre_label.text = nombre
	texto_label.text = lineas[0]
	caja.show()
	get_tree().paused = true  # el jugador no se mueve mientras lee

func _input(event: InputEvent) -> void:
	if not caja.visible:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		get_viewport().set_input_as_handled()
		if Engine.get_process_frames() == frame_apertura:
			return  # es la misma pulsación que abrió la caja
		indice += 1
		if indice < lineas.size():
			texto_label.text = lineas[indice]
		else:
			_cerrar()

func _cerrar() -> void:
	caja.hide()
	# Espera dos frames para que la misma pulsación no vuelva a abrirla.
	await get_tree().process_frame
	await get_tree().process_frame
	get_tree().paused = false
	activo = false
	terminado.emit()
