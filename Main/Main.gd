extends Node
var tile_tscn = preload("res://Tile/tile.tscn")



func _ready():
	$White.z_index = 100
	$White.modulate.a = 0


	for i in 4:
		for I in 4:
			var t = tile_tscn.instantiate()
			add_child(t)
			t.name = str((I + (i * 4)))
			t.position = Vector2(i * 128,I * 128) + Vector2(704,284)
			t.connect("exploto",Callable(self,"boom"))
	bombs()


func bombs():
	for i in 16:
		var t = get_node(str(i))
		if t.bobm == true:
			t.bobm = false

	for i in 2:
		var t = get_node(str(randi_range(0,15)))
		while t.bobm == true:
			t = get_node(str(randi_range(0,15)))
		t.bobm = true


func boom():
	for i in 16:
		var t = get_node(str(i))
		t.disabled = true
		Data.resetvar()
		$White/AnimationPlayer.play("flasbang")
		t.scale = Vector2(0,0)


func _process(_delta):
	$EndTurn.disabled = Data.anim




func _on_end_turn_pressed():
	for i in 16:
		var t = get_node(str(i))
		t.disabled = false
		t.reset()
		Data.resetvar()
		bombs()

