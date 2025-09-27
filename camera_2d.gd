extends Camera2D  

func _ready():
	make_current()  # kamera śledzi gracza
	var tilemap = get_parent().get_node("TileMap")
	var used_rect = tilemap.get_used_rect()
	var cell_size = tilemap.tile_set.tile_size  # dla Godot 4
	var map_size = used_rect.size * cell_size

	var screen_size = get_viewport_rect().size
	var zoom_factor = Vector2(
		map_size.x / screen_size.x,
		map_size.y / screen_size.y
	)

	zoom = zoom_factor
