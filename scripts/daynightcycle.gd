extends CanvasModulate
@export var gradient : GradientTexture1D
@export var INGAME_SPEED = 10
@export var INITIAL_HOUR = 6

var time : float = 0.0
var past_minute = -1

const MINUTES_PER_DAY = 1440
const MINUTES_PER_HOUR = 60
const INGAME_TO_REAL_MINUTE_DURATION = (2 * PI) / MINUTES_PER_DAY

func _ready() -> void:
	time = INGAME_TO_REAL_MINUTE_DURATION * INITIAL_HOUR * MINUTES_PER_HOUR
# Called every frame. 'delta' is the elapsed time since the previous frame.


func _process(delta: float) -> void:
	time += delta * INGAME_TO_REAL_MINUTE_DURATION * INGAME_SPEED
	var value = (sin(time - PI / 2) + 1.0) / 2.0
	if gradient:
		self.color = gradient.gradient.sample(value)
	_recalculate_time()
	
	
func _recalculate_time() -> void:
	var total_minutes = int(time / INGAME_TO_REAL_MINUTE_DURATION)
	var day = int(total_minutes / MINUTES_PER_DAY)
	var current_day_minutes = total_minutes % MINUTES_PER_DAY
	var hour = int(current_day_minutes / MINUTES_PER_HOUR)
	var minute = current_day_minutes % MINUTES_PER_HOUR
	if past_minute != minute:
		past_minute = minute
		Eventbus.emit_signal("time_tick",day,hour,minute)
