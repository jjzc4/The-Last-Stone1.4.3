extends Area2D

@onready var sonido_zona: AudioStreamPlayer2D = $sonidozona
var ya_sono := false

func _on_body_entered(body: Node2D) -> void:
	# Verifica que quien pisó la casilla sea el jugador
	if body is CharacterBody2D and not ya_sono:
		sonido_zona.play()
		ya_sono = true
