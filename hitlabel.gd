extends Label

const JUDGMENTS = {
	"HIT": {"text": "HIT! 20+", "color": Color.YELLOW},
	"NEAR": {"text": "NEAR HIT! 5+", "color": Color.WHITE},
	"MISS": {"text": "MISS... -2", "color": Color.CRIMSON}
}

func setup(type: String):
	
	if not JUDGMENTS.has(type):
		print("ERROR: Type '", type, "' not found in JUDGMENTS dictionary!")
	
	var data = JUDGMENTS.get(type, JUDGMENTS["MISS"])
	
	self.text = data["text"]
	self.modulate = data["color"]
	
	reset_size()
	animate()

func animate():
	modulate.a = 0.0
	pivot_offset = size / 2 
	scale = Vector2(0.5, 0.5)
	
	var tween = create_tween().set_parallel(true)
	
	tween.tween_property(self, "modulate:a", 1.0, 0.05)
	tween.tween_property(self, "modulate:a", 0.0, 0.4).set_delay(0.3)
	
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	tween.tween_property(self, "position:y", position.y - 60, 0.5)
	
	tween.chain().tween_callback(queue_free)
