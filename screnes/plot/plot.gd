extends StaticBody2D

enum State { EMPTY, GROWING, READY }
var current_state = State.EMPTY
var current_crop: CropData

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		on_clicked()

func on_clicked():
	if current_state == State.EMPTY:
		plant()
	elif current_state == State.READY:
		harvest()

func plant():
	# 这里先写死用萝卜，之后可以对接UI
	current_crop = load("res://Radish.tres") 
	current_state = State.GROWING
	$GrowthTimer.start(current_crop.growth_time)
	$CropSprite.texture = current_crop.stages[0] # 显示种子/幼苗

func _on_growth_timer_timeout():
	current_state = State.READY
	$CropSprite.texture = current_crop.stages[2] # 显示成熟图

func harvest():
	print("收获了：" + current_crop.crop_name)
	$CropSprite.texture = null
	current_state = State.EMPTY
