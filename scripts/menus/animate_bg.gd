extends TextureRect

@export var amplitude: float = 8.0
@export var speed: float = 1.0
@export var phase_offset: float = 0.0  

var start_y: float


func _ready():
    start_y = position.y


func _process(delta):
    position.y = start_y + sin(Time.get_ticks_msec() / 1000.0 * speed + phase_offset) * amplitude