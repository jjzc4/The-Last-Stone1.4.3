extends Area2D

var velocidad: float = 700.0
var direccion: Vector2 = Vector2.ZERO

func _ready() -> void:
	# Conectamos la detección de choque con el Area2D del diablillo
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	position += direccion * velocidad * delta
	
	# Borra la piedra si sale muy lejos de la pantalla para no gastar memoria
	if position.length() > 1500:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	# El Area2D (Diab1, Diab2...) es hijo del nodo que tiene el script diablillo.gd
	var diablillo = area.get_parent()
	if diablillo.has_method("recibir_piedrazo"):
		diablillo.recibir_piedrazo()
		queue_free() # La piedra desaparece al golpear
