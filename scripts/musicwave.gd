class_name MusicWave

static func audio_wave(delta, t : float , seconds_per_beat : float, wave_material : ShaderMaterial):
	var bus_index = AudioServer.get_bus_index("Master")
	var volume_db = AudioServer.get_bus_peak_volume_left_db(bus_index, 0)
	var lerped_intensity : float = 0.0
	var volume_linear = db_to_linear(volume_db)
	
	lerped_intensity = lerp(lerped_intensity, volume_linear, 20.0 * delta)
	
	wave_material.set_shader_parameter("intensity", lerped_intensity)

	var beat_phase := fmod(t, seconds_per_beat) / seconds_per_beat
	var pulse := exp(-beat_phase * 8.0)
	
	var wave_amp = 0.02 + (pulse * 0.13)
	
	wave_material.set_shader_parameter("amplitude", wave_amp)

static func audio_circle(t, seconds_per_beat, circle_material,delta):
	var bus_index = AudioServer.get_bus_index("Master")
	var volume_db = AudioServer.get_bus_peak_volume_left_db(bus_index, 0)
	var lerped_intensity : float = 0.0
	
	var beat_phase = fmod(t, seconds_per_beat) / seconds_per_beat
	var pulse = exp(-beat_phase * 5.0) 
	var volume_linear = db_to_linear(volume_db)
	
	var radius = 0.2 + (pulse * 0.1)
	circle_material.set_shader_parameter("base_radius", radius)
	lerped_intensity = lerp(lerped_intensity, volume_linear, 20.0 * delta)
	circle_material.set_shader_parameter("intensity", lerped_intensity)
