extends Node
## Autoload "Inventario": guarda qué objetos lleva Cantuña.
## No le pongas class_name: el nombre global lo da el Autoload.

signal inventario_cambiado
signal item_agregado(id: String)

## Catálogo de objetos del juego. Para agregar uno nuevo, solo añade una entrada.
## Si el PNG del icono todavía no existe, la UI muestra el texto "abrev".
const DATOS_ITEMS: Dictionary = {
	"ladrillo": {
		"nombre": "Ladrillo dorado",
		"abrev": "LAD",
		"icono": "res://Assets/Iconos/ladrillo.png",
		"max": 1,
	},
	"pieza_cruz": {
		"nombre": "Pieza de cruz",
		"abrev": "CRZ",
		"icono": "res://Assets/Iconos/pieza_cruz.png",
		"max": 3,
	},
	"agua_bendita": {
		"nombre": "Agua bendita",
		"abrev": "AGU",
		"icono": "res://Assets/Iconos/agua_bendita.png",
		"max": 1,
	},
}

## id (String) -> cantidad (int)
var items: Dictionary = {}


func agregar(id: String, cantidad: int = 1) -> bool:
	if not DATOS_ITEMS.has(id):
		push_warning("Inventario: objeto desconocido '%s'" % id)
		return false

	var actual: int = items.get(id, 0)
	var maximo: int = DATOS_ITEMS[id]["max"]
	if actual >= maximo:
		return false

	items[id] = mini(actual + cantidad, maximo)
	item_agregado.emit(id)
	inventario_cambiado.emit()
	return true


func quitar(id: String, cantidad: int = 1) -> bool:
	if not tiene(id, cantidad):
		return false

	items[id] -= cantidad
	if items[id] <= 0:
		items.erase(id)
	inventario_cambiado.emit()
	return true


func tiene(id: String, cantidad: int = 1) -> bool:
	return cantidad_de(id) >= cantidad


func cantidad_de(id: String) -> int:
	return items.get(id, 0)


func vaciar() -> void:
	items.clear()
	inventario_cambiado.emit()


## Para el final secreto: cruz completa (3 piezas) + agua bendita.
func tiene_equipo_final_secreto() -> bool:
	return tiene("pieza_cruz", 3) and tiene("agua_bendita")
