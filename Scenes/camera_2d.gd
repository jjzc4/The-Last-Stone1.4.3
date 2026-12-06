extends Camera2D

# Aquí asignarás tu nodo Paredes (o Suelo) desde el Inspector
@export var capa_mapa: TileMapLayer

func _ready() -> void:
	if capa_mapa == null:
		return
	
	# Obtiene el área exacta donde pintaste tiles y su tamaño en píxeles
	var rect_celdas := capa_mapa.get_used_rect()
	var tamano_celda := capa_mapa.tile_set.tile_size
	var origen := capa_mapa.global_position
	
	limit_left = int(origen.x) + rect_celdas.position.x * tamano_celda.x
	limit_top = int(origen.y) + rect_celdas.position.y * tamano_celda.y
	limit_right = int(origen.x) + rect_celdas.end.x * tamano_celda.x
	limit_bottom = int(origen.y) + rect_celdas.end.y * tamano_celda.y
