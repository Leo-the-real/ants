@tool
class_name NoisePreviewScene
extends Control

var _image_texture: ImageTexture

@onready var noise_display: TextureRect = $NoiseDisplay

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_image_texture = ImageTexture.new()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_image(image: Image):
	_image_texture.set_image(image)
	noise_display.texture = _image_texture 
