extends Control

signal playlist_button_pressed
signal saved_playlist_show
signal new_screen(new_state)

@onready var playlist_entry: LineEdit = $"Playlist Entry"
@onready var go_button: Button = $"Go Button"
@onready var saved_playlists_button: Button = $"Saved Playlists Button"
@onready var icon: TextureRect = $Icon
@onready var icon_sprite: Sprite2D = $"Icon Sprite"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	icon_beat() #called to keep the megamix heart beating



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible and tween and tween.is_valid() and not tween.is_running():
		icon_beat()


func _on_button_pressed() -> void: #called when the button is pressed
	#print("Button Pressed") 
	if playlist_entry.text != "": #as long as there is text in the entry box
		var playlist_id_start = playlist_entry.text.find("list=") + 5 #find the tag showing where the playlist id is
		#print(playlist_entry.text.substr(playlist_id_start))
		if playlist_entry.text.contains("&"): #If it contains the tracker info
			Global.playlist_id = playlist_entry.text.substr(playlist_id_start, playlist_entry.text.find("&")) #remove it and add it to the playlist
		else: #otherwise
			Global.playlist_id = playlist_entry.text.substr(playlist_id_start) #add it to the playlist
		
		Global.save_playlists(playlist_entry.text) #Save the entered playlist to the save file
		
		#print(Global.load_playlists())
		
		#await icon_transed
		
		new_screen.emit(3) #emit the signal that the button was pressed
	else:
		pass


func _on_saved_playlists_button_pressed() -> void:
	new_screen.emit(2)
	

signal icon_transed
var tween : Tween = create_tween()
func icon_beat():
	if tween: #If tween is already in use
		tween.kill() #kill it
	tween = create_tween() #and create a new one
	tween.set_loops() #then set the following properties to loop with each other
	tween.tween_property(icon_sprite, "scale", Vector2(0.4, 0.4) * Vector2(0.75, 0.75), 1.5) #Have the heart shrink to 1/4th the size
	tween.tween_property(icon_sprite, "scale", Vector2(0.4, 0.4), 1.5) #then grow back to normal
	#tween.stop()
	get_tree().create_timer(0.1).timeout #then await a very small timeout before restarting the loop
