class_name NoiseImageProperty
extends EditorProperty

const NOISE_PREVIEW = preload("uid://dueolw1s52l6")

var _fast_noise: FastNoiseLite
var _current_image : Image
var _noise_preview_object: NoisePreviewScene

var _is_updating_visuals:bool


func _init() -> void:
	_fast_noise = FastNoiseLite.new()
	_noise_preview_object = NOISE_PREVIEW.instantiate()
	add_child(_noise_preview_object)

func _update_property() -> void:
	_generatePreview() 
	
	

func _generatePreview():
	var noise_source:NoiseSource = get_edited_object()
	
	#apply values from noise source
	_fast_noise.noise_type = noise_source.noise_type
	_fast_noise.fractal_type = noise_source.fractal_type
	_fast_noise.frequency = noise_source.frequency
	_fast_noise.offset = noise_source.offset
	_fast_noise.fractal_octaves = noise_source.octaves
	_fast_noise.fractal_lacunarity = noise_source.fractal_lacunarity
	_fast_noise.fractal_gain = noise_source.fractal_gain
	_fast_noise.seed= noise_source.preview_seed
	#generate map
	_current_image = _fast_noise.get_image(256,256)
	
	#display map
	_noise_preview_object.set_image(_current_image)
	
