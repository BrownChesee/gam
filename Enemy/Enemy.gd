extends Area2D
var health = 20
var intencion = ["A1_X3","D3","A3_"]
var E_defensa = 0

func _process(_delta):
	$Label.text = str(health)
	$Ataque.text = intencion[0]



func nuevo_ataque():
	var repeat
	var i = intencion[0]
	E_defensa = 0
	intencion.push_back(intencion[0])

	if i.begins_with("A"):
		var daño = i.substr(1,2).to_int()
		if i.contains("X"):
			repeat = i.substr(4,4).to_int()
		else:
			repeat = 1
		for R in repeat:
			Data.P_health -= (clamp(daño - Data.def,0,1000000))

	if i.begins_with("D"):
		E_defensa = i.substr(1).to_int()


	intencion.remove_at(0)
