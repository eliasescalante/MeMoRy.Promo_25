extends Node2D

@onready var tiempo = $TIME
var music_win = AudioManager.get_node("SonidoDePresenta")
var music_nivel = AudioManager.get_node("Nivel")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music_nivel.stop()
	music_win.play()
	var minutos = int(GameState.tiempo_total / 60)
	var segundos = int(GameState.tiempo_total) % 60
	tiempo.text = "%02d:%02d" % [minutos, segundos]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://src/Main.tscn")



func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://src/scenes/credits.tscn")
	pass # Replace with function body.
