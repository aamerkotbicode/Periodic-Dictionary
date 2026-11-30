extends Control
@onready var name_label = $PanelContainer/VBoxContainer/MarginContainer/name
@onready var vnum_label = $PanelContainer/VBoxContainer/MarginContainer2/Vnum
@onready var tex = $TextureRect

var exampledb = {
	1:"هيدروجين",
	2:"هيليوم",
	3:"ليثيوم"
}
# Called when the node enters the scene tree for the first time.
func _ready():
	$options/ColorRect.position.x = -53
	tex.texture= load("res://Textures/Elements_numbered/Elements/%d.png" % Elementdb.element_num)
	var number = Elementdb.element_num
	if number == 2:
		$PanelContainer/VBoxContainer/MarginContainer6/solid.add_theme_font_size_override("normal_font_size", 15)
		$PanelContainer/VBoxContainer/MarginContainer7/liquid.add_theme_font_size_override("normal_font_size", 15)
		$PanelContainer/VBoxContainer/MarginContainer8/gas.add_theme_font_size_override("normal_font_size", 15)
	var data = ElementInfoDb.elements[number]
	var element_name = data["name"]
	var vnum = str(number)
	var mass = data["mass"]
	name_label.text = "الاسم:  [color=#65B5FF]" + element_name + "[/color]"
	vnum_label.text = "العدد الذري:  [color=#65B5FF]" + vnum + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer3/mass.text = "العدد الكتلي:  [color=#65B5FF]" + mass + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer4/catagory.text = "التصنيف:  [color=#65B5FF]" + data["category"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer6/solid.text = "- صلب عند:  [color=#65B5FF]" + data["solid"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer6/solid.text = "- صلب عند:  [color=#65B5FF]" + data["solid"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer7/liquid.text = "- سائل عند:  [color=#65B5FF]" + data["liquid"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer8/gas.text = "- غــاز عـنـد:  [color=#65B5FF]" + data["gas"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer9/group.text =  "رقم المجموعة:  [color=#65B5FF]" + data["group"] + "[/color]"
	$PanelContainer/VBoxContainer/MarginContainer10/period.text =  "رقم الدورة:  [color=#65B5FF]" + data["period"] + "[/color]"
	$PanelContainer2/VBoxContainer/MarginContainer/naturalcont.text = "[color=#65B5FF]" + data["natural_occurrence"] + "[/color]"
	$PanelContainer3/VBoxContainer/MarginContainer/desccont.text = "[color=#65B5FF]" + data["description"] + "[/color]"
# Called every frame. 'delta' is the elapsed time since the previous frame.

#هلا عامر #انت شخص مبدع, تقدر تسويها


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/table.tscn")

func _process(_delta: float) -> void:
	if Elementdb.arabic:
		$TextureRect/explaination.texture = load("res://Textures/card_explination_ar.png")
		$Button.text = "العودة الى الجدول --->"
	else:
		$TextureRect/explaination.texture = load("res://Textures/card_explination.png")
		$Button.text = "<--- back to table"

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
	
