extends Node
class_name StateMachine
 
var state = null: set = set_state
var prev_state = null
var states = {}
#var where_to = {}

@onready var parent = get_parent()

var state_map = []

func _process(delta: float) -> void:
	pass
#	if state != null:
#		state_logic(delta)
#		var trans = get_transition(delta)
#		
#		if trans != null:
#			set_state(trans)

func state_logic(delta):
	pass

func get_transition(delta):
	return null

func enter_state(new_state, old_state):
	if (not state_map.is_empty()):
		if (new_state == old_state): #if the state is attempting to go to previous screen
			prev_state = state_map[-1] #Set previous screen one back

func exit_state(old_state, new_state):
	if not (old_state == new_state): #if we aren't moving back through the map
		state_map.append(old_state) #add the old state to the state map

func set_state(new_state):
	if new_state != prev_state: #if the new state isn't the same as the old one
		#Set states properly for movement
		prev_state = state 
		state = new_state
		
		#if the states aren't null post setting them, call the enter/exit states
		if prev_state != null:
			exit_state(prev_state, new_state)
		if new_state != null:
			enter_state(new_state, prev_state)
	else: #if the new and old state are the same
		if not state_map.is_empty(): #if the state map isn't empty
			state = state_map.pop_back() #Set state to the last value in the state map and pop said value
			enter_state(state, prev_state) #call specifically enter state

#Add State to the state machine
func add_state(state_name):
	states[state_name] = states.size() #adds state to the end of the array

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST: #if the back button is pressed
		set_state(state_map[-1]) #set the state to the previous state
