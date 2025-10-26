extends Node2D

var music = AudioManager.get_node("MenuYCreditos")

func _ready() -> void:
	music.play()
	pass # Replace with function body.


# HAY QUE AGREGAR PARA REPRODUCIR EL AUDIO
func _process(delta: float) -> void:
	music_in_loop()

#FALTA AGREGAR LAS RUTAS A LAS ESCENA NIVEL 1
func _on_play_pressed() -> void:
	music.stop()
	get_tree().change_scene_to_file("res://src/scenes/levels/level_1.tscn")

func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://src/scenes/credits.tscn")

func music_in_loop():
	if not music.is_playing():
		music.play()
