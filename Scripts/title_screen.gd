extends Control
@onready var timer = $Timer
var change_time = 0.9
@onready var fontsett = load("res://Textures/TITLE_labelsettings.tres")
@onready var BUTTON_AR_FONT = load("res://Textures/Fonts/title fonts/monaco-kufi.ttf")
@onready var BUTTON_EN_FONT = load("res://Textures/Fonts/vertopal.com_english_pixel.ttf")
@onready var TABLE_AR_NOTITLE = load("res://Textures/mainboard_ar_notitle.png")
@onready var TABLE_EN_NOTITLE = load("res://Textures/mainboard_notitle.jpg")
#skyblue: Color(0.429, 0.56, 1.0)
#skyred: Color(1.0, 0.327, 0.235, 1.0)
func _ready() -> void:
	
	$options/CheckButton.visible = false #important but i dont know why
	$options/TextureRect.visible = false#important but i dont know why
	$ColorRect/Button.visible = false
	$ColorRect/Button.modulate.a = 0
	$options.modulate.a = 0
	$AnimationPlayer.play("new_animation")
	await $AnimationPlayer.animation_finished
	$ColorRect/Button.visible = true
	$AnimationPlayer.play("button_apper")
	await  $AnimationPlayer.animation_finished
	$AnimationPlayer.play("and dont forget about us!")
	await  $AnimationPlayer.animation_finished
	$options/CheckButton.visible = true #important but i dont know why
	$options/TextureRect.visible = true#important but i dont know why
	$ColorRect/Button.disabled = false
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
		$ColorRect/Button.text = "ادخل القاموس"
		$options.text = "اعدادات"
		$ColorRect/Button.add_theme_font_override("font", BUTTON_AR_FONT)
		$options.add_theme_font_override("font", BUTTON_AR_FONT)
		$Sprite2D.texture = TABLE_AR_NOTITLE
	else:
		$CenterContainer/Label.text = "Periodic Dictionary"
		$ColorRect/Button.text = "Enter"
		$options.text = "Options"
		$ColorRect/Button.add_theme_font_override("font", BUTTON_EN_FONT)
		$options.add_theme_font_override("font", BUTTON_EN_FONT)
		$Sprite2D.texture = TABLE_EN_NOTITLE

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	pass # Replace with function body.


func _on_button_pressed() -> void:
	$AnimationPlayer.play("fall")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://Scenes/table.tscn")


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
	
