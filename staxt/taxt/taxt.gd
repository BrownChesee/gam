extends TextureRect
var vinculo:int = 1


func _process(_delta):
	$Icon.frame = vinculo - 1
	if vinculo == 1:
		$Label.text = str(Data.atck)
	if vinculo == 2:
		$Label.text = str(Data.def)
