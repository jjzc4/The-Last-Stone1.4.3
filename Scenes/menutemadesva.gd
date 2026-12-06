extends AudioStreamPlayer2D

func _ready() -> void:
	iniciar_musica_con_fade(3.0)

func iniciar_musica_con_fade(duracion: float, volumen_objetivo: float = 0.0) -> void:
	volume_db = -80.0
	play()
	
	var tween = create_tween()
	tween.tween_property(self, "volume_db", volumen_objetivo, duracion)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
