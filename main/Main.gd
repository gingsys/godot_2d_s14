extends Node

export (PackedScene) var Apple

export (int) var playtime

var level
var score
var time_left
var screensize
var playing = false

func _ready():
	randomize()
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()
	new_game()
	
func new_game():
	playing = true
	level = 1
	score = 0
	time_left = playtime
	$Player.start($PlayerStart.position)
	$Player.show()
	$GameTimer.start()
	apple_spawn()
	
func apple_spawn():
	for i in 3 + level:
		var apple = Apple.instance()
		$AppleContainer.add_child(apple)
		apple.screensize = screensize
		
		apple.position = Vector2(
			rand_range(0, screensize.x),
			rand_range(0, screensize.y)
		)
		
	pass
