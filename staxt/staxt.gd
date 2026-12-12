extends Control
var numb:int = 0
var taxt_scene = preload("res://staxt/taxt/Taxt.tscn")


func _create_new():
	numb += 1
	var t = taxt_scene.instantiate()
	$H.add_child(t)
	t.name = str(numb)
	t.vinculo = Data.clicktipe



func _purga():
		for i in $H.get_child_count():
			var t = get_node("H/" + str(i + 1))
			t.queue_free()
		numb = 0



func _ready():
	Data.connect("crea",Callable(self,"_create_new"))
	Data.connect("destruye",Callable(self,"_purga"))
