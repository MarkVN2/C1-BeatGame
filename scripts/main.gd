extends Node2D

@export var bpm := 120.0
@export var hit_window := 0.08
@export var near_hit_window :=  0.15

@onready var music : AudioStreamPlayer =  $Music

@onready var wave_rectangle : ColorRect = $AudioWaves/AudioWave 
@onready var wave_material : ShaderMaterial = wave_rectangle.material
var hit_label = preload("uid://chfjeiidddv3v")

@onready var circle_wave: ColorRect = $CircleWaves/CircleWave
@onready var circle_material : ShaderMaterial = circle_wave.material

var current_tween : Tween

var seconds_per_beat : float

func _ready():
	seconds_per_beat = 60.0/bpm
	music.play()
	
func _process(delta):
	if not music.playing:
		return
	
	var t = music.get_playback_position()
	
	MusicWave.audio_wave(delta,t,seconds_per_beat,wave_material)
	MusicWave.audio_circle(t, seconds_per_beat, circle_material,delta)

func _input(event):
	if event.is_action_pressed("hit") and music.playing:
		judge_hit()
		
func judge_hit():
	var t = music.get_playback_position()
	var nearest_beat = round(t / seconds_per_beat) * seconds_per_beat
	var spawn_pos = Vector2(180,0)
	var delta = abs(t- nearest_beat)
	
	if delta <= hit_window:
		animate_reaction(0.2, 1.0)
		spawn_judgment("HIT", spawn_pos)
		Score.addScore(20)
	elif delta <= near_hit_window:
		animate_reaction(0.1 ,0.4)
		spawn_judgment("NEAR", spawn_pos)
		Score.addScore(5)
	else: 
		animate_reaction(-0.1, -1.0)
		spawn_judgment("MISS", spawn_pos)
		Score.removeScore(2)
func animate_reaction(target_offset: float, target_color : float):
	if current_tween:
		current_tween.kill()
	
	current_tween = create_tween()
	
	circle_material.set_shader_parameter("reaction_offset", target_offset)
	circle_material.set_shader_parameter("color_state", target_color)
	current_tween.set_parallel(true)
	
	current_tween.tween_property(circle_material, "shader_parameter/reaction_offset", 0.0, 0.4)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	current_tween.tween_property(circle_material, "shader_parameter/color_state", 0.0, 0.4)\
		.set_trans(Tween.TRANS_LINEAR)
func spawn_judgment(type: String, spawn_pos: Vector2):
	var j = hit_label.instantiate()
	get_tree().root.add_child(j)
	
	j.global_position = spawn_pos
	
	j.setup(type)
