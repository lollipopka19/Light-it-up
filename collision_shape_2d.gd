extends CharacterBody2D

@export var fire_scene: PackedScene  # przypisz Fire.tscn w edytorze

func _ready():
	connect("body_entered", _on_body_entered)

func _on_body_entered(body):
	if body.name == "main":  # używamy Twojej nazwy gracza
		var fire = fire_scene.instantiate()
		fire.global_position = global_position
		get_parent().add_child(fire)
		queue_free()
