@tool
extends EditorPlugin
signal inspector_edited 

var _inspector_noise_image : InspectorPluginNoiseImage
var _inspector_instance: EditorInspector
var _is_updating: bool

func _enable_plugin() -> void:
	# Add autoloads here.
	pass


func _disable_plugin() -> void:
	# Remove autoloads here.
	pass


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	_inspector_noise_image = InspectorPluginNoiseImage.new()
	add_inspector_plugin(_inspector_noise_image)
	_inspector_instance = EditorInterface.get_inspector()
	_inspector_instance.property_edited.connect(_update_noise)
	

func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	pass
	
func _update_noise(property: String):
	if ((_inspector_instance.get_edited_object() is NoiseSource) and not _is_updating) :
		print(property)
		_is_updating = true
		var object = _inspector_instance.get_edited_object()
		object.notify_property_list_changed()
		#EditorInterface.inspect_object(null)
		#EditorInterface.call_deferred("inspect_object", object, "", true)
		_is_updating = false
