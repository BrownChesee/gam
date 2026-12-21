extends Node
var tile_array = []
var atck = 0
var def = 0
var anim = false
var clicktipe = 0
var exploded = false
var P_health = 20
signal crea
signal destruye




func resetvar():
	emit_signal("destruye")
	atck = 0
	def = 0



func add(v):
	if v > 2:
		def += 1
		if def == 1:
			clicktipe = 2
			emit_signal("crea")
	else:
		atck += 1
		if atck == 1:
			clicktipe = 1
			emit_signal("crea")
