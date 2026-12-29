extends MeshInstance3D

@export var noise_source: NoiseSource
@export var plane_width:float = 10
@export var plane_depth:float = 10
@export var plane_subdivide_width: int = 10
@export var plane_subdivide_depth: int = 10
@export var water_height :int = -2


var fast_noise := FastNoiseLite.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.action_press("debug_reload")
	generate_map()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _noise_settings():
	randomize()
	fast_noise.seed = randi()
	fast_noise.noise_type = noise_source.noise_type
	fast_noise.fractal_type = noise_source.fractal_type
	fast_noise.frequency = noise_source.frequency
	fast_noise.fractal_octaves = noise_source.octaves
	

func generate_map():
	
	
	
	var surface_array = []
	surface_array.resize(Mesh.ARRAY_MAX)
	
	var verts = PackedVector3Array()
	var uvs = PackedVector2Array()
	var normals = PackedVector3Array()
	var indices = PackedInt32Array()
	var colors = PackedColorArray()
	
	
	
	var segment_length_width: float = plane_width/ plane_subdivide_width
	var segment_length_depth: float = plane_depth/ plane_subdivide_depth
	_noise_settings()
	
	for y in plane_subdivide_depth + 1:
		for x in plane_subdivide_width + 1:
			
			var height:float = fast_noise.get_noise_2d(x,y)
			height *= 10
			height = clamp(height,water_height,200)
			
			var vert := Vector3(x*segment_length_width,height,y*segment_length_depth)
			verts.append(vert)
			normals.append(Vector3.ZERO)
			uvs.append(Vector2(x/(plane_subdivide_width+1),y/(plane_subdivide_depth+1)))
			if(height<= -2):
				colors.append(Color.DARK_TURQUOISE)
			elif(height>-2 && height <= 0):
				colors.append(Color.SANDY_BROWN)
			elif(height>0 && height <= 4.5):
				colors.append(Color.WEB_GREEN)
			elif(height>4.5 && height <= 10):
				colors.append(Color.WHITE_SMOKE)
				
			if(x<plane_subdivide_width && y < plane_subdivide_depth):
				var index = x + y * (plane_subdivide_width+1)
				
				indices.append(index);
				indices.append(index+1)
				indices.append(index+2+plane_subdivide_width)
				
				indices.append(index);
				indices.append(index+2+plane_subdivide_width)
				indices.append(index+1+plane_subdivide_width)
				
	var triangle_first_vert = 0
	
	
	while triangle_first_vert < indices.size():
		var A = verts[indices[triangle_first_vert]]
		var B = verts[indices[triangle_first_vert+1]]
		var C = verts[indices[triangle_first_vert+2]]
		
		var AB = Vector3(A-B)
		var AC =  Vector3(A-C)
		
		var normal:Vector3 = AC.cross(AB)
		
		
		
		normals[indices[triangle_first_vert]] += normal
		normals[indices[triangle_first_vert+1]] += normal
		normals[indices[triangle_first_vert+2]] += normal
		
		triangle_first_vert += 3
	
	for i in range(normals.size()):
		normals[i] = normals[i].normalized()
		
	for i in normals.size():
		
		var flatness = absf(Vector3(normals[i]).dot(Vector3.UP))
		if(flatness<=0.65 && verts[i].y >= 2):
			colors[i] = Color.DIM_GRAY
		
		
		
	surface_array[Mesh.ARRAY_VERTEX] = verts
	surface_array[Mesh.ARRAY_TEX_UV] = uvs
	surface_array[Mesh.ARRAY_NORMAL] = normals
	surface_array[Mesh.ARRAY_INDEX] = indices
	surface_array[Mesh.ARRAY_COLOR] = colors
	
	
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, surface_array)

func reload_map():
	delete_map()
	randomize()
	fast_noise.seed = randi()
	generate_map()
	

func delete_map():
	mesh.clear_surfaces()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("debug_reload"):
		reload_map()
