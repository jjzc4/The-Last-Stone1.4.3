extends CanvasLayer
# Inventario completo en un solo archivo. Se agrega como Autoload.

const CARPETA := "res://Assets/inventario/"  # si no hay iconos, usa cuadros de color
const MOSTRAR_TODO := false  # true para probar con todos los objetos

var barra: HBoxContainer
var ladrillo: TextureRect
var cruz: TextureRect
var agua: TextureRect
var cantidad: Label

func _ready() -> void:
	layer = 100
	var escala := maxi(1, int(get_viewport().get_visible_rect().size.y / 216.0))
	scale = Vector2(escala, escala)

	barra = HBoxContainer.new()
	barra.position = Vector2(8, 8)
	barra.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	barra.add_theme_constant_override("separation", 4)
	barra.visible = false
	add_child(barra)

	ladrillo = _crear_casilla("ladrillo.png", Color("#F29E4C"))
	cruz = _crear_casilla("cruz.png", Color("#FFC857"))
	agua = _crear_casilla("agua.png", Color("#4FC3F7"))

	cantidad = Label.new()
	cantidad.position = Vector2(7, 13)
	cantidad.add_theme_font_size_override("font_size", 8)
	cantidad.add_theme_constant_override("outline_size", 3)
	cantidad.add_theme_color_override("font_outline_color", Color("#1A1625"))
	cruz.get_parent().add_child(cantidad)
	print("Inventario cargado. Presiona Enter.")

func _crear_casilla(archivo: String, color: Color) -> TextureRect:
	var casilla := ColorRect.new()
	casilla.color = Color("#6B6478")
	casilla.custom_minimum_size = Vector2(24, 24)
	barra.add_child(casilla)

	var fondo := ColorRect.new()
	fondo.color = Color("#3B3548")
	fondo.position = Vector2(2, 2)
	fondo.size = Vector2(20, 20)
	casilla.add_child(fondo)

	var icono := TextureRect.new()
	icono.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icono.position = Vector2(4, 4)
	icono.size = Vector2(16, 16)
	if ResourceLoader.exists(CARPETA + archivo):
		icono.texture = load(CARPETA + archivo)
	else:
		var imagen := Image.create(8, 8, false, Image.FORMAT_RGBA8)
		imagen.fill(color)
		icono.texture = ImageTexture.create_from_image(imagen)
	casilla.add_child(icono)
	return icono

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			var menu := _menu_abierto()
			if menu != null:
				print("Inventario bloqueado por: ", menu.name)
				return
			barra.visible = not barra.visible
			print("Inventario visible: ", barra.visible)

# Devuelve el menú visible del grupo "sin_inventario", o null.
func _menu_abierto() -> Node:
	for nodo in get_tree().get_nodes_in_group("sin_inventario"):
		if nodo is CanvasItem and not nodo.is_visible_in_tree():
			continue
		if nodo is CanvasLayer and not nodo.visible:
			continue
		return nodo
	return null

func _process(_delta: float) -> void:
	if _menu_abierto() != null:
		barra.hide()

	var tiene_ladrillo := MOSTRAR_TODO
	var tiene_agua := MOSTRAR_TODO
	var piezas := 3 if MOSTRAR_TODO else 0
	var estado := get_node_or_null("/root/GameState")
	if estado != null and not MOSTRAR_TODO:
		tiene_ladrillo = estado.get("tiene_ladrillo") == true
		tiene_agua = estado.get("tiene_agua") == true
		var valor = estado.get("piezas")
		if valor != null:
			piezas = valor

	ladrillo.visible = tiene_ladrillo
	agua.visible = tiene_agua
	cruz.visible = piezas > 0
	cantidad.text = "%d/3" % piezas
