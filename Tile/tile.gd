extends Area2D
var bobm = false
var disabled = false
signal exploto
var tiletipe = randi_range(0,4)



func _on_button_pressed():
	if bobm == true:
		Data.anim = true
		var twb = create_tween()
		twb.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUINT).set_parallel(true)
		twb.tween_property($Tile/white,"modulate:a",1,1)
		await twb.finished
		exploto.emit()
		$Tile/white.modulate.a = 0
		Data.anim = false

	else:
		if disabled == false:
			Data.add(tiletipe)
			disabled = true
		var twb = create_tween()
		twb.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
		twb.tween_property($Tile,"scale",Vector2(1.8,0.5),0.05)
		twb.tween_property($Tile,"scale",Vector2(1,1),0.3)



func _process(_delta):
	if tiletipe > 2:
		$Tile.frame_coords.x = 1
	else:
		$Tile.frame_coords.x = 0




func reset():
	if disabled == true and Data.exploded == false:
		var twds = create_tween()
		twds.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
		twds.tween_property($Tile,"modulate:a",0,0.2)
		tiletipe = randi_range(0,4)
		twds.tween_property($Tile,"modulate:a",1,0.2)

	if Data.exploded:
		tiletipe = randi_range(0,4)
		var twr = create_tween()
		twr.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
		twr.tween_property(self,"scale",Vector2(1,1),1)





func _on_blink_timeout():
	$Tile.frame_coords.y = 1
	$Blink/B.start(0.1)
	await $Blink/B.timeout
	$Tile.frame_coords.y = 0
	$Blink.start(randf_range(3,12.5))


func _ready():
	$Blink.start(randf_range(3,12.5))



