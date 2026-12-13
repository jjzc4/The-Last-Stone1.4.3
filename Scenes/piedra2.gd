extends Area2D

var velocidad: float = 750.0
var direccion: Vector2 = Vector2.ZERO

func _ready() -> void:
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	position += direccion * velocidad * delta
	
	# Elimina la piedra si sale muy lejos de la pantalla
	if global_position.length() > 2000:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	# Como ahora el Area2D ES el diablillo principal, verificamos directamente sobre "area"
	if area.has_method("recibir_piedrazo"):
		area.recibir_piedrazo()
		queue_free()
