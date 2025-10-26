extends Node2D

@onready var animacion = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.reiniciar()
	animacion.play("init")
	await get_tree().create_timer(7.0).timeout
	ir_a_menu()
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func ir_a_menu():
	if !animacion.is_playing():
		get_tree().change_scene_to_file("res://src/scenes/menu.tscn")
	
