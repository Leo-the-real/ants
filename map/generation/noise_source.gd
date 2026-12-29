class_name NoiseSource
extends Resource

@export_category("Noise Type")
@export var noise_type : FastNoiseLite.NoiseType = FastNoiseLite.TYPE_SIMPLEX
@export var fractal_type : FastNoiseLite.FractalType= FastNoiseLite.FRACTAL_FBM

@export_category("Noise Settings")
@export var frequency : float = 0.01
@export var offset : Vector3 = Vector3.ZERO

@export_category("Octave Settings")
@export var octaves : int = 5
@export var fractal_gain : float = 0.5
@export var fractal_lacunarity : float = 2.0

@export_category("Preview Settings")
@export var preview_seed : int = 0

var _fast_noise : FastNoiseLite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
