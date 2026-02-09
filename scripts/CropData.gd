extends Resource
class_name CropData

@export var name: String = "白萝卜"
@export var growth_stages: Array[Texture2D] # 存放不同阶段的图片
@export var growth_time: float = 60.0 # 总生长秒数
@export var sell_price: int = 50
