@tool
class_name InspectorPluginNoiseImage
extends EditorInspectorPlugin


func _can_handle(object: Object) -> bool:
	return object is NoiseSource

func _parse_property(object: Object, type: Variant.Type, name: String, hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
		if name == "preview_seed":
			var property := NoiseImageProperty.new()
			
			add_custom_control(property)
			return true
		return false
func _parse_end(object: Object) -> void:
	var property := NoiseImageProperty.new()
	
