extends Camera2D

func _ready():
	make_current()  # aktywuj kamerę

	# Ustaw pozycję kamery na środek planszy
	position = Vector2(640, 480)  # środek planszy 1280x960

	# Zoom, żeby wszystko się zmieściło na ekranie 1280x720
	zoom = Vector2(1.0, 1.33)  # pionowy zoom większy, bo plansza wyższa niż ekran
