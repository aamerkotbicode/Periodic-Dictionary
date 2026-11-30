extends Control
@onready var BUTTON_AR_FONT = load("res://Textures/Fonts/title fonts/monaco-kufi.ttf")
@onready var BUTTON_EN_FONT = load("res://Textures/Fonts/vertopal.com_english_pixel.ttf")
@onready var TABLE_AR_NOTITLE = load("res://Textures/mainboard_ar_notitle.png")
@onready var TABLE_EN_NOTITLE = load("res://Textures/mainboard_notitle.jpg")
var change_time = 0.9
@onready var fontsett = load("res://Textures/TITLE_labelsettings.tres")

func _ready():
	$options/ColorRect.position.x = -53
	for button in $buttons.get_children():
		var number = int(button.name)

		button.pressed.connect(_on_element_pressed.bind(number))

	while true:
		await get_tree().create_timer(change_time).timeout
		fontsett.font_color = Color(1.0, 0.327, 0.235, 1.0)
		fontsett.outline_color = Color(0.429, 0.56, 1.0)
		await get_tree().create_timer(change_time).timeout
		fontsett.font_color = Color(0.429, 0.56, 1.0)
		fontsett.outline_color = Color(1.0, 0.327, 0.235, 1.0)
		
func _process(_delta: float) -> void:
	if Elementdb.arabic:
		$CenterContainer/Label.text = "القاموس الدوري"
		$options.text = "اعدادات"
		$options.add_theme_font_override("font", BUTTON_AR_FONT)
		$table.texture = TABLE_AR_NOTITLE
	else:
		$table.texture = TABLE_EN_NOTITLE
		$CenterContainer/Label.text = "Periodic Dictionary"
		$options.text = "Options"
		$options.add_theme_font_override("font", BUTTON_EN_FONT)

func _on_element_pressed(number: int):
	Elementdb.element_num = number
	print(number)
	get_tree().change_scene_to_file("res://Scenes/element_info.tscn")
	

var option_open = false
func _on_options_pressed():
	$options/CheckButton.button_pressed = Elementdb.arabic
	option_open = !option_open
	if option_open:
		$options/options_ani.play("ooptions")
	else:
		$options/options_ani.play("coptions")
func _on_check_button_pressed():
	if $options/CheckButton.button_pressed:
		Elementdb.arabic = true
	else:
		Elementdb.arabic = false
		$options/CheckButton.button_pressed = Elementdb.arabic
