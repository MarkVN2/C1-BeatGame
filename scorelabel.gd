extends Label

func _process(delta: float) -> void:
	text = String.num_int64(Score.score)
