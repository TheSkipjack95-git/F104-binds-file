local cpt_cmn_folder = folder.."../../../Cockpit/Common/"
dofile(cpt_cmn_folder.."devices_common.lua")
dofile(cpt_cmn_folder.."command_defs.lua")
dofile(folder.."../../../Tools.lua")
dofile(folder.."../../input_tools.lua")

local res
if isJoystick(deviceName) then
	res = {keyCommands = {}, axisCommands = {}}
else
	res = {keyCommands = {}}
end
	
local function addInputEntryKey(defs, keyb_combos, joy_combos)
	addInputEntryKeyCmn(res.keyCommands, deviceName, defs, keyb_combos, joy_combos)
end

local function addInputEntryAxis(defs, combos)
	addInputEntryAxisCmn(res.axisCommands, deviceName, defs, combos)
end

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- General--------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


	--Toggle Pilot Body
	addInputEntryKey({down = iCommandCockpitShowPilotOnOff, 										name = _('Show Pilot Body'), 			category = _('General')},
	{{key = 'P', reformers = {'RShift'}}})
	
	-- Pilot Visor Toggle
	addInputEntryKey({down = globCmds.Cmd45, cockpit_device_id = devices.MAIN, name = _('Toggle Visor Up/Down'), category =_('General')},
		{{key = 'H'}})

	
	-- Autostart
	addInputEntryKey({down = iCommandEnginesStart, 													name = ('Auto Start'), 								category = _('Cheat')},
		{{key = 'Home',  reformers = {'LWin'}}})																				
	addInputEntryKey({down = iCommandEnginesStop,  													name = ('Auto Stop') , 								category = _('Cheat')},
		{{key = 'End' ,  reformers = {'LWin'}}})

	-- Service hatches
	addInputEntryKey({down = globCmds.Cmd42, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Open/Close'), 	category = {_('Misc')}})
	addInputEntryKey({down = globCmds.Cmd43, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Open'), 		category = {_('Misc')}})
	addInputEntryKey({down = globCmds.Cmd44, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Close'), 		category = {_('Misc')}})

	-- Camera Transpose Mode
	addInputEntryKey({down = iCommandViewTransposeModeOn, up = iCommandViewTransposeModeOff, 		name = _('Camera transpose mode (press and hold)'), category = _('View Cockpit')},
		{{key = 'F1', reformers = {'LShift'}}})
	
	-- Visual Recon Mode
	addInputEntryKey({down = iCommand_ExplorationStart, 											name = _('Enable visual recon mode'), 				category = _('View Cockpit')})

-- Communications

	-- Communications Menu
	addInputEntryKey({down = devCmds.Cmd605, up = devCmds.Cmd605, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Communication menu - Ground Crew (Intercom)'), 	category = {_('Radio system'), ('UHF Radio')},
	{{key = '\\', reformers = {'RAlt'}}}})

	-- Ground crew button
	addInputEntryKey({down = devCmds.Cmd605, up = devCmds.Cmd605, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Ground crew button'), category = {_('Right console'), _('Interphone')}})

	-- Push-to-talk button (Voice Chat)
	addInputEntryKey({down = iCommandVoIPRadioPushToTalkEnableDisableVoice, up = iCommandVoIPRadioPushToTalkEnableDisableVoice, value_down = 1, value_up = 0, name = _('Push-to-talk button (Voice Chat)'), category = {_('Radio system')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Flight Controls--------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Control stick

	-- Stick hide/unhide
	addInputEntryKey({down = devCmds.Cmd2,  cockpit_device_id = devices.MAIN, value_down = 1.0, 	name = _('Show/Hide Flight Stick'), 	category = {_('Stick')}})

	-- Stick movement
	addInputEntryKey({down = iCommandPlaneUpStart, 			up = iCommandPlaneUpStop, 			name = _('Aircraft Pitch Down'), 		category = _('Flight Control')},
		{{key = 'Up'}})	
	addInputEntryKey({down = iCommandPlaneDownStart,		up = iCommandPlaneDownStop,			name = _('Aircraft Pitch Up'),			category = _('Flight Control')},	
		{{key = 'Down'}})	
	addInputEntryKey({down = iCommandPlaneLeftStart,		up = iCommandPlaneLeftStop,			name = _('Aircraft Bank Left'),			category = _('Flight Control')},
		{{key = 'Left'}})	
	addInputEntryKey({down = iCommandPlaneRightStart,		up = iCommandPlaneRightStop,		name = _('Aircraft Bank Right'),		category = _('Flight Control')},
		{{key = 'Right'}})
	
	-- Trim
	addInputEntryKey({pressed = iCommandPlaneTrimUp,		up = iCommandPlaneTrimStop, 		name = _('Trim: Nose Up'),				category = _('Stick'), _('Flight Control'), _('*Essential binds*')}, 
		{{key = '.', reformers = {'RCtrl'}}})
	addInputEntryKey({pressed = iCommandPlaneTrimDown,		up = iCommandPlaneTrimStop, 		name = _('Trim: Nose Down'),			category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = ';', reformers = {'RCtrl'}}})	
	addInputEntryKey({pressed = iCommandPlaneTrimLeft,		up = iCommandPlaneTrimStop,			name = _('Trim: Left Wing Down'),		category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = ',', reformers = {'RCtrl'}}})	
	addInputEntryKey({pressed = iCommandPlaneTrimRight,		up = iCommandPlaneTrimStop, 		name = _('Trim: Right Wing Down'),		category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = '/', reformers = {'RCtrl'}}})

	-- Droppable stores release button (Pickle Switch)
	addInputEntryKey({down = devCmds.Cmd251, up = devCmds.Cmd251, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Droppable stores release button (Pickle Switch)'), category = {_('Stick'), _('*Essential binds*')}},
		{{key = 'Space', reformers = {"RAlt"}}})
	
	-- Trigger switch
	addInputEntryKey({down = devCmds.Cmd250, up = devCmds.Cmd250, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Trigger second detent'), category = {_('Stick'), _('*Essential binds*')}},
		{{key = 'Space'}})
	
	-- Radar action reject button
	addInputEntryKey({down = devCmds.Cmd14, up = devCmds.Cmd14, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Action-Reject Switch'), category = {_('Stick'), _('Radar'), _('*Essential binds*')}})

	-- Nose wheel steering button
	addInputEntryKey({down = devCmds.Cmd15, up = devCmds.Cmd15, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Nose wheel steering button'), category = {_('Stick'), _('Hydraulic system'), _('*Essential binds*')}})

	-- Autopilot/APC disengage switch
	addInputEntryKey({down = devCmds.Cmd16, up = devCmds.Cmd16, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Autopilot Emergency Disengage Switch'), category = {_('Stick'), _('Autopilot'), _('APC system'), _('*Essential binds*')}})


-- Throttle lever

	-- Throttle
	addInputEntryKey({pressed = iCommandThrottleIncrease, 	up = iCommandThrottleStop,  			name = _('Throttle Up'),				category = {_('Throttle lever'), _('Flight Control'), _('Engine'), _('*Essential binds*')}},
		{{key = 'Num+'}})		
	addInputEntryKey({pressed = iCommandThrottleDecrease, 	up = iCommandThrottleStop, 				name = _('Throttle Down'),				category = {_('Throttle lever'), _('Flight Control'), _('Engine'), _('*Essential binds*')}},
		{{key = 'Num-'}})		

	-- Microphone button
	addInputEntryKey({down = devCmds.Cmd349, up = devCmds.Cmd349, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Microphone button'), category = {_('Throttle lever'), _('UHF Radio'), _('*Essential binds*')}},
		{{key = 'T'}})

	-- Airbrake
	addInputEntryKey({down = iCommandPlaneAirBrake,			up = iCommandPlaneAirBrake, 			name = _('Airbrake'),							category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B'}})
	addInputEntryKey({down = iCommandPlaneAirBrakeOn,		up = iCommandPlaneAirBrakeOn, 			name = _('Airbrake On Unstable'),				category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B', reformers = {'LShift'}}})
	addInputEntryKey({down = iCommandPlaneAirBrakeOff,		up = iCommandPlaneAirBrakeOff,			name = _('Airbrake Off Unstable'),				category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B', reformers = {'LCtrl'}}})
	addInputEntryKey({pressed = devCmds.Cmd680, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake On'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})
	addInputEntryKey({pressed = devCmds.Cmd681, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake Off'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})
	addInputEntryKey({pressed = devCmds.Cmd682, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake Neutral'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})

-- Throttle cut/idle
	addInputEntryKey({down = devCmds.Cmd37, up = devCmds.Cmd37, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - toggle Cut/Idle'), category = {_('Throttle quadrant'), _('Engine')}},
	{{key = 'I'}})
	addInputEntryKey({down = devCmds.Cmd32, up = devCmds.Cmd32, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - Cut'), category = {_('Throttle quadrant'), _('Engine')}},
	{{key = 'I', reformers = {"LCtrl"}}})
	addInputEntryKey({down = devCmds.Cmd32, up = devCmds.Cmd32, cockpit_device_id = devices.MAIN, value_down = 0.75, value_up = 0.0, name = _('Throttle Cut/Idle switch - Idle'), category = {_('Throttle quadrant'), _('Engine')}},
	{{key = 'I', reformers = {"LShift"}}})
	addInputEntryKey({down = devCmds.Cmd33, up = devCmds.Cmd33, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - Cut while held pressed'), category = {_('Throttle quadrant'), _('Engine')}},
	{{key = 'I', reformers = {"LAlt"}}})	

-- Rudder Pedals

	-- Rudder
	addInputEntryKey({down = iCommandPlaneLeftRudderStart,	up = iCommandPlaneLeftRudderStop,		name = _('Aircraft Rudder Left'),		category = _('Flight Control')},
		{{key = 'Z'}})		
	addInputEntryKey({down = iCommandPlaneRightRudderStart,	up = iCommandPlaneRightRudderStop,		name = _('Aircraft Rudder Right'),		category = _('Flight Control')},
		{{key = 'X'}})

	-- Wheelbrakes
	addInputEntryKey({down = iCommandPlaneWheelBrakeOn, up = iCommandPlaneWheelBrakeOff, 			name = _('Wheel Brake On'),				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'W'}})
	addInputEntryKey({down = iCommandPlaneWheelBrakeLeftOn, up = iCommandPlaneWheelBrakeLeftOff, 	name = _('Wheel Brake Left On/Off'), 				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'X', reformers = {'LCtrl'}}})
	addInputEntryKey({down = iCommandPlaneWheelBrakeRightOn, up = iCommandPlaneWheelBrakeRightOff, 	name = _('Wheel Brake Right On/Off'), 				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'X', reformers = {'LAlt'}}})
	
-- Anti-skid switch
	addInputEntryKey({down = devCmds.Cmd114, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-skid switch - ON'), category = {_('Left forward panel'), _('Anti-skid')}})
	addInputEntryKey({down = devCmds.Cmd114, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-skid switch - OFF'), category = {_('Left forward panel'), _('Anti-skid')}})	
	
	-- Rudder trim
	--addInputEntryKey({pressed = iCommandPlaneTrimLeftRudder,	up = iCommandPlaneTrimStop, 		name = _('Trim: Rudder Left'),			category = _('Flight Control')},
	--	{{key = 'Z', reformers = {'RCtrl'}}})		
	--addInputEntryKey({pressed = iCommandPlaneTrimRightRudder,	up = iCommandPlaneTrimStop, 		name = _('Trim: Rudder Right'),			category = _('Flight Control')},
	--	{{key = 'X', reformers = {'RCtrl'}}})		

	-- Rudder trim switch
	addInputEntryKey({down = devCmds.Cmd3, up = devCmds.Cmd3, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Rudder trim switch - LEFT'), category = {_('Left console'), _('Flight Control')}},
		{{key = 'Z', reformers = {'RCtrl'}}})
	addInputEntryKey({down = devCmds.Cmd4, up = devCmds.Cmd4, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Rudder trim switch - RIGHT'), category = {_('Left console'), _('Flight Control')}},
		{{key = 'X', reformers = {'RCtrl'}}})



-- Auxiliary trim control panel
	
	-- Auxiliary trim control switch (roll)
	addInputEntryKey({down = devCmds.Cmd211, up = devCmds.Cmd211, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Auxiliary trim control switch (roll) - RIGHT'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd210, up = devCmds.Cmd210, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Auxiliary trim control switch (roll) - LEFT'), category = {_('Flight Control'), _('Left console')}})
	
	-- Auxiliary trim control switch (pitch)
	addInputEntryKey({down = devCmds.Cmd212, up = devCmds.Cmd212, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Auxiliary trim control switch (pitch) - DOWN'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd213, up = devCmds.Cmd213, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Auxiliary trim control switch (pitch) - UP'), category = {_('Flight Control'), _('Left console')}})

	-- Auxiliary trim selector switch guard
	addInputEntryKey({down = devCmds.Cmd208, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Auxiliary trim selector switch guard - OPEN'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd208, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Auxiliary trim selector switch guard - CLOSE'), category = {_('Flight Control'), _('Left console')}})
	
	-- Auxiliary trim selector switch
	addInputEntryKey({down = devCmds.Cmd209, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Auxiliary trim selector switch - STICK TRIM'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd209, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Auxiliary trim selector switch - AUX TRIM'), category = {_('Flight Control'), _('Left console')}})
	
-- Stick shaker motoring ground test switch
	addInputEntryKey({down = devCmds.Cmd468, up = devCmds.Cmd468, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Stick shaker motoring ground test switch'), category = {_('Left console'), _('Flight Control')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Auxilliary Flight Controls-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Slat/flap					
	addInputEntryKey({down = iCommandPlaneFlaps,													name = _('Slat/Flap lever - one step up/down'),		category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F'}})
	addInputEntryKey({down = iCommandPlaneFlapsOn,													name = _('Slat/Flap lever - one step down'),		category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F', reformers = {'LShift'}}})
	addInputEntryKey({down = iCommandPlaneFlapsOff,													name = _('Slat/Flap lever - one step up'),			category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F', reformers = {'LCtrl'}}})

	addInputEntryKey({down = devCmds.Cmd83, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Flap lever - landing flaps'), category = {_('Throttle quadrant'), _('Wing flap system'), _('*Essential binds*')}},
	{{key = 'F', reformers = {"LWin"}}})
	addInputEntryKey({down = devCmds.Cmd82, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Flap lever - T.O. flaps'), category = {_('Throttle quadrant'), _('Wing flap system'), _('*Essential binds*')}},
	{{key = 'F', reformers = {"RAlt"}}})
	addInputEntryKey({down = devCmds.Cmd81, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Flap lever - full up'), category = {_('Throttle quadrant'), _('Wing flap system'), _('*Essential binds*')}},
	{{key = 'F', reformers = {"LAlt"}}})

-- Flap assymetry panel
	
	-- Event button
	addInputEntryKey({down = devCmds.Cmd85, up = devCmds.Cmd85, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Event button'), category = {_('Instrument panel'), _('Systems')}}) --Also not sure what this does
	
	-- Flap asymmetry warning light
	addInputEntryKey({down = devCmds.Cmd86, up = devCmds.Cmd86, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Flap asymmetry warning light - PUSH'), category = {_('Instrument panel'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd87, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Flap asymmetry warning light - Increase'), category = {_('Instrument panel'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd87, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Flap asymmetry warning light - Decrease'), category = {_('Instrument panel'), _('Warning Lights')}})
	
-- Landing gear

	--Landing Gear Up/Down
	addInputEntryKey({down = iCommandPlaneGear,														name = _('Landing Gear Up/Down'),					category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},                   
		{{key = 'G'}})
	
	--Landing Gear Up
	addInputEntryKey({down = iCommandPlaneGearUp,													name = _('Landing Gear Up'),						category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},
		{{key = 'G', reformers = {'LCtrl'}}})
	
	--Landing Gear Down
	addInputEntryKey({down = iCommandPlaneGearDown,													name = _('Landing Gear Down'),						category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},
		{{key = 'G', reformers = {'LShift'}}})

	-- Landing gear lever uplock
	addInputEntryKey({down = devCmds.Cmd113, up = devCmds.Cmd113, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Landing gear lever uplock'), category = {_('Left forward panel'), _('Landing gear')}})
	
	-- Down-lock mech override button
	addInputEntryKey({down = devCmds.Cmd112, up = devCmds.Cmd112, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Down-lock mech override button'), category = {_('Left forward panel'), _('Landing gear')}})
	
	-- Manual landing gear release handle
	addInputEntryKey({down = devCmds.Cmd119, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Manual landing gear release handle - Pull'), category = {_('Instrument panel'), _('Landing gear')}})
	addInputEntryKey({down = devCmds.Cmd119, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Manual landing gear release handle - Push'), category = {_('Instrument panel'), _('Landing gear')}})



-- Arresting hook
	
	-- Arresting hook release button
	addInputEntryKey({down = devCmds.Cmd342, up = devCmds.Cmd342, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Arresting hook release button'), category = {_('Front structure'), _('Arresting hook')}})
	
	-- Arresting hook indicator light
	addInputEntryKey({down = devCmds.Cmd345, up = devCmds.Cmd345, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Arresting hook indicator light - PUSH'), category = {_('Front structure'), _('Arresting hook')}})
	addInputEntryKey({pressed = devCmds.Cmd346, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Arresting hook indicator light - Increase'), category = {_('Front structure'), _('Arresting hook')}})
	addInputEntryKey({pressed = devCmds.Cmd346, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Arresting hook indicator light - Decrease'), category = {_('Front structure'), _('Arresting hook')}})

-- Drag chute 
	
	-- Drag Chute Handle
	addInputEntryKey({down = devCmds.Cmd340, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Drag chute handle - Pull'), category = _('Instrument panel'), _('Drag chute system'), _('*Essential binds*')},
	{{key = 'P'}})
	addInputEntryKey({down = devCmds.Cmd340, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Drag chute handle - Push'), category = _('Instrument panel'), _('Drag chute system'), _('*Essential binds*')})



-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--ZELL-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	
	-- ZELL Raise to position
	addInputEntryKey({down = iCommandPlaneErectZELL,	name = _('ZELL raise To start position'),	                category = {_('ZELL')}})
	
	-- ZELL Launch
	addInputEntryKey({down = devCmds.Cmd980, up = devCmds.Cmd980,	cockpit_device_id = devices.MAIN, value_down = 1.0,	 value_up = 0.0, name = _('ZELL launch button'),	category = {_('ZELL'), _('Throttle lever'), _('*Essential binds*')}})
	
	-- ZELL Launch Arming
	addInputEntryKey({down = devCmds.Cmd867,	cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('ZELL launch arming switch - ARMED'),	    category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd867,	cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('ZELL launch arming switch - SAFE'),	    category = {_('ZELL')}})
	
	-- ZELL Normal Jettison
	addInputEntryKey({down = devCmds.Cmd861,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL normal jettison - RELEASE'),			category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd861,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL normal jettison - SAFE'),			category = {_('ZELL')}})
	
	-- ZELL Emergency Jettison
	addInputEntryKey({down = devCmds.Cmd859,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL emergency jettison - RELEASE'),		category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd859,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL emergency jettison - SAFE'),			category = {_('ZELL')}})
	
	-- ZELL Normal Jettison Arming
	addInputEntryKey({down = devCmds.Cmd871,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL normal jettison arming - ARMED'),	category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd871,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL normal jettison arming - SAFE'),		category = {_('ZELL')}})
	
	-- ZELL Emergency Jettison Arming
	addInputEntryKey({down = devCmds.Cmd869,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL emergency jettison arming - ARMED'),	category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd869,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL emergency jettison arming - SAFE'),	category = {_('ZELL')}})
	
	-- ZELL Circuit Breaker
	addInputEntryKey({down = devCmds.Cmd865,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL circuit breaker - OUT'),				category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd865,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL circuit breaker - IN'),				category = {_('ZELL')}})

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Cockpit--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Canopy controls

	-- Full open lock release
	addInputEntryKey({down = devCmds.Cmd93, up = devCmds.Cmd93, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Full open lock release'), category = {_('Canopy controls')}})
	
	-- Canopy handle
	addInputEntryKey({down = devCmds.Cmd94, cockpit_device_id = devices.MAIN, value_down = 0.99, name = _('Canopy handle - OPEN/CLOSE'), category = {_('Canopy controls')}},
		{{key = 'C', reformers = {"LCtrl"}}})
	
	-- Internal lock lever
	addInputEntryKey({down = devCmds.Cmd95, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Internal lock lever - Unlocked'), category = {_('Right wall'), _('Canopy controls')}})
	addInputEntryKey({down = devCmds.Cmd95, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Internal lock lever - Locked'), category = {_('Right wall'), _('Canopy controls')}})
	
	--Canopy Open/Close			
	--addInputEntryKey({down = iCommandPlaneFonar,													name = _('Canopy Open/Close'),						category = _('Systems')},
	--	{{key = 'C', reformers = {'LCtrl'}}})

	-- Canopy jettison handle
	addInputEntryKey({down = devCmds.Cmd70, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Canopy jettison handle - Pull'), category = {_('Instrument panel'), _('Canopy controls')}})
	addInputEntryKey({down = devCmds.Cmd70, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Canopy jettison handle - Push'), category = {_('Instrument panel'), _('Canopy controls')}})

--Mirrors

	-- Mirrors Unfold
	addInputEntryKey({down = devCmds.Cmd100, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mirrors - Fold'), category = {_('Front structure'), _('Mirrors')}},
		{{key = 'M', reformers = {"RCtrl", "RShift"}}})
	addInputEntryKey({down = devCmds.Cmd100, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mirrors - Unfold'), category = {_('Front structure'), _('Mirrors')}},
		{{key = 'M', reformers = {"RCtrl", "RAlt"}}})
	
	-- Toggle Mirrors
	addInputEntryKey({down = devCmds.Cmd169, cockpit_device_id = devices.MAIN, value_down = 1.0, 	name = _('Toggle Mirrors'),							category = {_('Front structure'), _('Mirrors')}, features = {"Mirrors"}},
		{{key = 'M' }})	

-- Sliding glare shield

	-- Left sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd607, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Left sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd607, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Left sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})

	-- Central sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd608, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Central sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd608, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Central sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})

	-- Right sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd609, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Right sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd609, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Right sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Flight Instruments---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Clock
	
	-- Clock winding and time setting knob
	addInputEntryKey({pressed = devCmds.Cmd126, up = devCmds.Cmd126, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Clock winding and time setting knob - Clockwise'), category = {_('Clock')}})
	addInputEntryKey({pressed = devCmds.Cmd126, up = devCmds.Cmd126, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Clock winding and time setting knob - Counterclockwise'), category = {_('Clock')}})
	
	-- Elapsed time control button
	addInputEntryKey({down = devCmds.Cmd129, up = devCmds.Cmd129, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Elapsed time control button'), category = {_('Clock')}},
		{{key = 'W', reformers = {"RAlt"}}})
	
	-- Clock winding/setting lever
	addInputEntryKey({down = devCmds.Cmd128, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Clock winding/setting lever - Setting'), category = {_('Clock')}})
	addInputEntryKey({down = devCmds.Cmd128, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Clock winding/setting lever - Winding'), category = {_('Clock')}})	


-- Altimeter
	
	-- Barometric adjustment knob
	addInputEntryKey({pressed = devCmds.Cmd132, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Barometric adjustment knob - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd132, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Barometric adjustment knob - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})
	
	-- RESET-STBY switch
	addInputEntryKey({down = devCmds.Cmd134, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RESET-STBY switch - STBY'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({down = devCmds.Cmd134, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RESET-STBY switch - RESET'), category = {_('Instrument panel'), _('Air data system')}})	

	-- Radioaltimeter
	addInputEntryKey({pressed = devCmds.Cmd136, up = devCmds.Cmd136, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Radioaltimeter - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd136, up = devCmds.Cmd136, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Radioaltimeter - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})


-- Airspeed and Mach number indicator

	-- 	Airspeed marker knob
	addInputEntryKey({pressed = devCmds.Cmd130, up = devCmds.Cmd130, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Airspeed marker knob - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd130, up = devCmds.Cmd130, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Airspeed marker knob - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})
	
-- Standby compass
	
	-- Compass fold forward
	addInputEntryKey({down = devCmds.Cmd18, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Compass fold forward - Fold'), category = {_('Instrument panel'), _('Navigation')}})
	addInputEntryKey({down = devCmds.Cmd18, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Compass fold forward - Unfold'), category = {_('Instrument panel'), _('Navigation')}})

	-- Compass light knob
	addInputEntryKey({pressed = devCmds.Cmd19, cockpit_device_id = devices.MAIN, value_pressed = 1, name = _('Compass light knob increase'), category = {_('Instrument panel'), _('Navigation')}})
	addInputEntryKey({pressed = devCmds.Cmd19, cockpit_device_id = devices.MAIN, value_pressed = -1, name = _('Compass light knob decrease'), category = {_('Instrument panel'), _('Navigation')}})

-- Accelerometer
	
	-- Accelerometer reset button
	addInputEntryKey({down = devCmds.Cmd181, up = devCmds.Cmd181, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Accelerometer reset button'), category = {_('Instrument panel')}})

-- Standby attitude indicator
	
	-- Adjustment knob (Standby attitude indicator pull-to-erect and pitch trim correction knob)
	addInputEntryKey({down = devCmds.Cmd155, up = devCmds.Cmd155, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Standby attitude indicator pull-to-erect'), category = {_('Instrument panel')}})
	addInputEntryKey({pressed = devCmds.Cmd157, cockpit_device_id  = devices.MAIN, value_pressed = 0.25, name = _('Standby attitude indicator pitch trim correction knob - Clockwise'), category = {_('Instrument panel')}})
	addInputEntryKey({pressed = devCmds.Cmd157, cockpit_device_id  = devices.MAIN, value_pressed = -0.25, name = _('Standby attitude indicator pitch trim correction knob - Counterclockwise'), category = {_('Instrument panel')}})

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Engine Controls------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Engine start switches
	
	-- Start switch 1
	addInputEntryKey({down = devCmds.Cmd39, up = devCmds.Cmd39, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Start switch 1 - START'), category = {_('Left forward panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd40, up = devCmds.Cmd40, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Start switch 1 - STOP'), category = {_('Left forward panel'), _('Engine')}})
	
	-- Start switch 2
	addInputEntryKey({down = devCmds.Cmd41, up = devCmds.Cmd41, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Start switch 2 - START'), category = {_('Left forward panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd42, up = devCmds.Cmd42, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Start switch 2 - STOP'), category = {_('Left forward panel'), _('Engine')}})

	-- Engine motoring
	addInputEntryKey({down = devCmds.Cmd38, up = devCmds.Cmd38, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engine motoring'), category = {_('Right console'), _('Engine')}})

-- Emergency nozzle closure handle
	addInputEntryKey({down = devCmds.Cmd53, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Emergency nozzle closure handle - OUT'), category = {_('Instrument panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd53, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Emergency nozzle closure handle - IN'), category = {_('Instrument panel'), _('Engine')}})	
	

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Electrical System---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Generator switches
	
	-- Generator no.1 switch guard
	addInputEntryKey({down = devCmds.Cmd71, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Generator no.1 switch guard - OPEN'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd71, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Generator no.1 switch guard - CLOSE'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.1 switch
	addInputEntryKey({down = devCmds.Cmd73, up = devCmds.Cmd73, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Generator no.1 switch - ON-RESET'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd74, up = devCmds.Cmd74, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Generator no.1 switch - OFF'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.2 switch guard
	addInputEntryKey({down = devCmds.Cmd75, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Generator no.2 switch guard - OPEN'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd75, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Generator no.2 switch guard - CLOSE'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.2 switch
	addInputEntryKey({down = devCmds.Cmd77, up = devCmds.Cmd77, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Generator no.2 switch - ON-RESET'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd78, up = devCmds.Cmd78, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Generator no.2 switch - OFF'), category = {_('Right forward panel'), _('Electrical system')}})

-- Hydraulic generator reset button
	addInputEntryKey({down = devCmds.Cmd163, up = devCmds.Cmd163, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Hydraulic generator reset button'), category = {_('Right forward panel'), _('Hydraulic system')}})

-- Ram air turbine extension handle
	addInputEntryKey({down = devCmds.Cmd29, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ram air turbine extension handle - OUT'), category = {_('Instrument panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd29, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ram air turbine extension handle - IN'), category = {_('Instrument panel'), _('Electrical system')}})	


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Fuel System---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Fuel control panel
	
	-- External tank fuel selector switch
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External tank fuel selector switch - TIP'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External tank fuel selector switch - OFF'), category = {_('Left console'), _('Fuel system')}})	
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('External tank fuel selector switch - PYLON'), category = {_('Left console'), _('Fuel system')}})
	
	-- Fuel shut-off switch guard
	addInputEntryKey({down = devCmds.Cmd45, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Fuel shut-off switch guard - OPEN'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd45, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Fuel shut-off switch guard - CLOSE'), category = {_('Left console'), _('Fuel system')}})

	-- Fuel shut-off switch
	addInputEntryKey({down = devCmds.Cmd48, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Fuel shut-off switch - ON'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd48, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Fuel shut-off switch - OFF'), category = {_('Left console'), _('Fuel system')}})
	
	-- Selected tank empty light
	addInputEntryKey({down = devCmds.Cmd407, up = devCmds.Cmd407, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Selected tank empty light - PUSH'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({pressed = devCmds.Cmd408, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Selected tank empty light - Increase'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({pressed = devCmds.Cmd408, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Selected tank empty light - Decrease'), category = {_('Left console'), _('Fuel system')}})

	-- Fuel quantity and warning lights test switch
	addInputEntryKey({down = devCmds.Cmd57, up = devCmds.Cmd57, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Fuel quantity and warning lights test switch - FUEL QUANTITY'), category = {_('Right forward panel'), _('Fuel system'), _('Warning Lights')}})
	addInputEntryKey({down = devCmds.Cmd58, up = devCmds.Cmd58, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Fuel quantity and warning lights test switch - WARNING LIGHTS TEST'), category = {_('Right forward panel'), _('Fuel system'), _('Warning Lights')}})

-- External fuel quantity indicator selector switch
	addInputEntryKey({down = devCmds.Cmd30, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External fuel quantity indicator selector switch - TIP'), category = {_('Instrument panel'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd30, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External fuel quantity indicator selector switch - PYLON'), category = {_('Instrument panel'), _('Fuel system')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Stability and Autoflight---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Autopilot control panel
	
	-- Turn switch
	addInputEntryKey({down = devCmds.Cmd215, up = devCmds.Cmd215, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Turn switch - RIGHT'), category = {_('Left console'), _('Autopilot')}})
	addInputEntryKey({down = devCmds.Cmd214, up = devCmds.Cmd214, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Turn switch - LEFT'), category = {_('Left console'), _('Autopilot')}})
	
	-- Heading switch
	addInputEntryKey({down = devCmds.Cmd217, up = devCmds.Cmd217, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Heading switch - NAV'), category = {_('Left console'), _('Autopilot')}})
	addInputEntryKey({down = devCmds.Cmd216, up = devCmds.Cmd216, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Heading switch - Left'), category = {_('Left console'), _('Autopilot')}})
	
	-- Engage switch
	addInputEntryKey({down = devCmds.Cmd218, up = devCmds.Cmd218, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engage switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware
	
	-- Altitude hold switch
	addInputEntryKey({down = devCmds.Cmd219, up = devCmds.Cmd219, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Altitude hold switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware

	-- Mach hold switch
	addInputEntryKey({down = devCmds.Cmd220, up = devCmds.Cmd220, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mach hold switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware


-- Stability control switches
	
	-- Roll damper switch guard
	addInputEntryKey({down = devCmds.Cmd202, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Roll damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd202, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Roll damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Roll damper switch
	addInputEntryKey({down = devCmds.Cmd203, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Roll damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd203, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Roll damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	
	-- Pitch damper switch guard
	addInputEntryKey({down = devCmds.Cmd200, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Pitch damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd200, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Pitch damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Pitch damper switch
	addInputEntryKey({down = devCmds.Cmd201, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitch damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd201, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitch damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	-- Yaw damper switch guard
	addInputEntryKey({down = devCmds.Cmd204, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Yaw damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd204, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Yaw damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Yaw damper switch
	addInputEntryKey({down = devCmds.Cmd205, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Yaw damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd205, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Yaw damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	
	-- Automatic pitch control cutout switch guard
	addInputEntryKey({down = devCmds.Cmd206, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Automatic pitch control cutout switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd206, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Automatic pitch control cutout switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})

	-- Automatic pitch control cutout switch
	addInputEntryKey({down = devCmds.Cmd207, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Automatic pitch control cutout switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd207, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Automatic pitch control cutout switch - OFF'), category = {_('Left console'), _('Flight Control')}})

	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Radar Controls-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Radar control panel
	
	-- TT-ST switch
	addInputEntryKey({down = devCmds.Cmd415, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('TT-ST switch - TT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd415, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('TT-ST switch - ST'), category = {_('Left console'), _('Radar')}})
	
	-- Altitude set and range gate knob
	addInputEntryKey({pressed = devCmds.Cmd921, cockpit_device_id  = devices.RADAR, value_pressed = 0.1, name = _('Altitude set and range gate knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd921, cockpit_device_id  = devices.RADAR, value_pressed = -0.1, name = _('Altitude set and range gate knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd920, name = _('Altitude set and range gate knob - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- Radar mode selector
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('Radar mode selector - OFF'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.1, name = _('Radar mode selector - SBY'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.2, name = _('Radar mode selector - GCG'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.3, name = _('Radar mode selector - AA'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.4, name = _('Radar mode selector - GMP'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.5, name = _('Radar mode selector - GMS'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.6, name = _('Radar mode selector - AG'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('Radar mode selector - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('Radar mode selector - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	
	-- CENT CONTR switch
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('CENT CONTR switch - RIGHT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('CENT CONTR switch - CENT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('CENT CONTR switch - LEFT'), category = {_('Left console'), _('Radar')}})
	
	-- Antenna tilt thumbwheel
	addInputEntryKey({pressed = devCmds.Cmd923, cockpit_device_id = devices.RADAR, value_pressed = 0.2, name = _('Antenna tilt thumbwheel - Up'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd923, cockpit_device_id = devices.RADAR, value_pressed = -0.2, name = _('Antenna tilt thumbwheel - Down'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd922, name = _('Antenna tilt thumbwheel - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- IF gain thumbwheel
	addInputEntryKey({pressed = devCmds.Cmd925, cockpit_device_id = devices.RADAR, value_pressed = 0.2, name = _('IF gain thumbwheel - Decrease'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd925, cockpit_device_id = devices.RADAR, value_pressed = -0.2, name = _('IF gain thumbwheel - Increase'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd924, name = _('IF gain thumbwheel - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- Range switch
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('Range switch - 10-1000'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('Range switch - 20-1500'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('Range switch - 40-2000'), category = {_('Left console'), _('Radar')}})
	
	-- RANGE CURSOR knob
	addInputEntryKey({pressed = devCmds.Cmd422, cockpit_device_id  = devices.RADAR, value_pressed = 1.0, name = _('RANGE CURSOR knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd422, cockpit_device_id  = devices.RADAR, value_pressed = -1.0, name = _('RANGE CURSOR knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	
	-- OFFSET CURSOR knob
	addInputEntryKey({pressed = devCmds.Cmd423, cockpit_device_id  = devices.RADAR, value_pressed = 1.0, name = _('OFFSET CURSOR knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd423, cockpit_device_id  = devices.RADAR, value_pressed = -1.0, name = _('OFFSET CURSOR knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})

		-- Narrow scan switch
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Narrow scan switch - Forward'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Narrow scan switch - Aft'), category = {_('Left console'), _('Radar')}})

	-- Transmitter reset button
	addInputEntryKey({down = devCmds.Cmd335, up = devCmds.Cmd335, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Transmitter reset button'), category = {_('Front structure'), _('Systems')}})


	-- Radar lock-on light
	addInputEntryKey({down = devCmds.Cmd22, up = devCmds.Cmd22, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Radar lock-on light - PUSH'), category = {_('Front structure'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd23, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radar lock-on light - Increase'), category = {_('Front structure'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd23, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radar lock-on light - Decrease'), category = {_('Front structure'), _('Radar')}})
	
-- Radar indicator and control panel
	
	-- Erase intensity dial
	addInputEntryKey({pressed = devCmds.Cmd60, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Erase intensity dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd60, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Erase intensity dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Cursor dial
	addInputEntryKey({pressed = devCmds.Cmd61, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cursor dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd61, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cursor dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Transmitter tune switch
	addInputEntryKey({down = devCmds.Cmd62, up = devCmds.Cmd62, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Transmitter tune switch - INCR'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd63, up = devCmds.Cmd63, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Transmitter tune switch - DECR'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Light dim dial
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Light dim dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Light dim dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Horizon line center dial
	addInputEntryKey({pressed = devCmds.Cmd65, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Horizon line center dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd65, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Horizon line center dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Clutter elimination switch
	addInputEntryKey({down = devCmds.Cmd66, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Clutter elimination switch - ON'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd66, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Clutter elimination switch - OFF'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Memory dial
	addInputEntryKey({pressed = devCmds.Cmd67, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Memory dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd67, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Memory dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})

	-- Video pedestal dial
	addInputEntryKey({pressed = devCmds.Cmd68, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Video pedestal dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd68, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Video pedestal dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- RED knob
	addInputEntryKey({pressed = devCmds.Cmd69, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('RED knob - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd69, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('RED knob - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--UHF Radio-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--UHF Radio
	
	-- UHF preset channel selector
	addInputEntryKey({down = devCmds.Cmd405, cockpit_device_id = devices.MAIN, value_down = -0.03, name = _('UHF preset channel selector - Clockwise'), category = {_('Instrument panel'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd405, cockpit_device_id = devices.MAIN, value_down = 0.03, name = _('UHF preset channel selector - Counterclockwise'), category = {_('Instrument panel'), _('UHF Radio')}})
	
	-- Voice emer guard
	addInputEntryKey({down = devCmds.Cmd233, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Voice emer guard - OPEN'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd233, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Voice emer guard - CLOSE'), category = {_('Left console'), _('UHF Radio')}})

	-- Voice emer switch
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Voice emer switch - Forward'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Voice emer switch - Aft'), category = {_('Left console'), _('UHF Radio')}})


-- UHF command radio control panel
	
	-- Manual frequency selector knob (hundreds MHz)
	addInputEntryKey({down = devCmds.Cmd455, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (hundreds MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd455, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (hundreds MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (tens MHz)
	addInputEntryKey({down = devCmds.Cmd885, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (tens MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd885, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (tens MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (units MHz)
	addInputEntryKey({down = devCmds.Cmd886, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (units MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd886, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (units MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (tenths MHz)
	addInputEntryKey({down = devCmds.Cmd887, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (tenths MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd887, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (tenths MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})

	-- Tone button
	addInputEntryKey({down = devCmds.Cmd459, up = devCmds.Cmd459, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Tone button'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Mode switch
	addInputEntryKey({down = devCmds.Cmd460, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mode switch - MAN'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd460, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mode switch - PRE'), category = {_('Left console'), _('UHF Radio')}})
	
	-- UHF Radio volume control knob
	addInputEntryKey({pressed = devCmds.Cmd891, cockpit_device_id  = devices.MAIN, value_pressed = 0.1, name = _('UHF Radio volume control knob - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({pressed = devCmds.Cmd891, cockpit_device_id  = devices.MAIN, value_pressed = -0.1, name = _('UHF Radio volume control knob - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryAxis({action = devCmds.Cmd890, name = _('UHF Radio volume control knob - Axis'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Function switch
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Function switch - OFF'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Function switch - T/R'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Function switch - T/R + G'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Function switch - ADF'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd889, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Function switch - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd889, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Function switch - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})

-- UHF antenna select switch
	addInputEntryKey({down = devCmds.Cmd230, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF antenna select switch - TOP'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd230, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('UHF antenna select switch - BOTTOM'), category = {_('Left console'), _('UHF Radio')}})

-- Emergency UHF control panel
	
	-- RCV-RCV/XMT switch guard
	addInputEntryKey({down = devCmds.Cmd463, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('RCV-RCV/XMT switch guard - OPEN'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd463, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('RCV-RCV/XMT switch guard - CLOSE'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- RCV-RCV/XMT switch
	addInputEntryKey({down = devCmds.Cmd464, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RCV-RCV/XMT switch - RCV'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd464, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RCV-RCV/XMT switch - RCV/XMT'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- Emergency UHF Radio volume control knob
	addInputEntryKey({pressed = devCmds.Cmd898, cockpit_device_id  = devices.MAIN, value_pressed = -0.1, name = _('Emergency UHF Radio volume control knob - Clockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({pressed = devCmds.Cmd898, cockpit_device_id  = devices.MAIN, value_pressed = 0.1, name = _('Emergency UHF Radio volume control knob - Counterclockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryAxis({action = devCmds.Cmd466, name = _('Emergency UHF Radio volume control knob - Axis'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- Channel select switch
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Channel select switch - OFF'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Channel select switch - 1'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Channel select switch - 2'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Channel select switch - GUARD'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd897, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel select switch - Clockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd897, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel select switch - Counterclockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})

	
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Warning Lights-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Fire warning light
	
	-- Left fire warning light
	addInputEntryKey({down = devCmds.Cmd20, up = devCmds.Cmd20, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Left fire warning light'), category = {_('Instrument panel'), _('Warning Lights')}})
	
	-- Right fire warning light
	addInputEntryKey({down = devCmds.Cmd21, up = devCmds.Cmd21, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Right fire warning light'), category = {_('Instrument panel'), _('Warning Lights')}})

-- Compressor inlet temperature warning light
	addInputEntryKey({down = devCmds.Cmd28, up = devCmds.Cmd28, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Compressor inlet temperature warning light'), category = {_('Instrument panel'), _('Warning Lights')}})


-- Engine oil level low warning light
	addInputEntryKey({down = devCmds.Cmd159, up = devCmds.Cmd159, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engine oil level low warning light - PUSH'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd160, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Engine oil level low warning light - Increase'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd160, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Engine oil level low warning light - Decrease'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})

-- Oil warn test button
	addInputEntryKey({down = devCmds.Cmd162, up = devCmds.Cmd162, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Oil warn test button'), category = {_('Right forward panel'), _('Engine')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Weapons Control System-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Armament control panel
	
	-- Optical boresight test switch
	addInputEntryKey({down = devCmds.Cmd379, up = devCmds.Cmd379, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Optical boresight test switch'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Bomb arming switch
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb arming switch - NOSE & TAIL'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb arming switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Bomb arming switch - TAIL ONLY'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Bomb release switch
	addInputEntryKey({down = devCmds.Cmd381, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb release switch - AUTO RELEASE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd381, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb release switch - MANUAL RELEASE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Armament mode selector switch
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Armament mode selector switch - ROCKET'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Armament mode selector switch - GUN'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Armament mode selector switch - MISSILE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 1
	addInputEntryKey({down = devCmds.Cmd383, up = devCmds.Cmd383, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Tip'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 2
	addInputEntryKey({down = devCmds.Cmd384, up = devCmds.Cmd384, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Wing'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 3
	addInputEntryKey({down = devCmds.Cmd385, up = devCmds.Cmd385, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Fuselage'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 4
	addInputEntryKey({down = devCmds.Cmd386, up = devCmds.Cmd386, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Fuselage'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 5
	addInputEntryKey({down = devCmds.Cmd387, up = devCmds.Cmd387, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Wing'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 6
	addInputEntryKey({down = devCmds.Cmd388, up = devCmds.Cmd388, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Tip'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Mechanical cage knob
	addInputEntryKey({down = devCmds.Cmd389, up = devCmds.Cmd389, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mechanical cage knob'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Manual reticle depression control knob
	addInputEntryKey({pressed = devCmds.Cmd390, up = devCmds.Cmd390, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Manual reticle depression control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd390, up = devCmds.Cmd390, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Manual reticle depression control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Optical sight switch
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Optical sight switch - NORM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Optical sight switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Optical sight switch - MANUAL'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Ammunition rounds counter reset switch
	addInputEntryKey({down = devCmds.Cmd394, up = devCmds.Cmd394, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Ammunition rounds counter reset switch - FAST'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd393, up = devCmds.Cmd393, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Ammunition rounds counter reset switch - SLOW'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Missile signal volume control knob
	addInputEntryKey({pressed = devCmds.Cmd395, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Missile signal volume control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd395, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Missile signal volume control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Forward firing master arming switch guard
	addInputEntryKey({down = devCmds.Cmd396, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Forward firing master arming switch guard - OPEN'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd396, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Forward firing master arming switch guard - CLOSE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Forward firing master arming switch
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Forward firing master arming switch - ARMT & CAM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Forward firing master arming switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Forward firing master arming switch - CAM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Infrared sight switch
	addInputEntryKey({down = devCmds.Cmd398, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Infrared sight switch - ON'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd398, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Infrared sight switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Infrared brightness control knob
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Infrared brightness control knob - 1'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Infrared brightness control knob - 2'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Infrared brightness control knob - 3'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Infrared brightness control knob - 4'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Infrared brightness control knob - 5'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Infrared brightness control knob - 6'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.6, name = _('Infrared brightness control knob - 7'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.7, name = _('Infrared brightness control knob - 8'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Infrared brightness control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Infrared brightness control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Optical sight reticle light control knob
	addInputEntryKey({pressed = devCmds.Cmd400, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Optical sight reticle light control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd400, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Optical sight reticle light control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

-- Rocket select switch
	addInputEntryKey({down = devCmds.Cmd231, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rocket select switch - AUTO'), category = {_('Left console'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd231, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rocket select switch - MANUAL'), category = {_('Left console'), _('Weapons system')}})

-- Stores jettison

	-- External stores jettison button
	addInputEntryKey({down = devCmds.Cmd334, up = devCmds.Cmd334, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores jettison button'), category = {_('Left forward panel'), _('Fuel system'), _('Weapons system')}})
	
	-- Pylon jettison guard
	addInputEntryKey({down = devCmds.Cmd314, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Pylon jettison guard - OPEN'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd314, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Pylon jettison guard - CLOSE'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})
	
	-- Pylon jettison switch
	addInputEntryKey({down = devCmds.Cmd311, up = devCmds.Cmd311, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Pylon jettison switch'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})

-- Optical sight servoamplifier test button
	addInputEntryKey({down = devCmds.Cmd591, up = devCmds.Cmd591, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Optical sight servoamplifier test button'), category = {_('Right console'), _('Weapons system')}})
	
-- Dual Timer Control Panel
	
	-- TIMER RUN-IN knob
	addInputEntryKey({down = devCmds.Cmd540, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('TIMER RUN-IN knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd540, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('TIMER RUN-IN knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	
	-- TIMER RELEASE knob
	addInputEntryKey({down = devCmds.Cmd542, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('TIMER RELEASE knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd542, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('TIMER RELEASE knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	
	-- Power-On light
	addInputEntryKey({down = devCmds.Cmd544, up = devCmds.Cmd544, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Power-On light - PUSH'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd545, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Power-On light - Increase'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd545, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Power-On light - Decrease'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

	-- Extra RUN-IN TIMER knob
	addInputEntryKey({down = devCmds.Cmd603, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Extra RUN-IN TIMER knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd603, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Extra RUN-IN TIMER knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

	
	-- Extra timer switch
	addInputEntryKey({down = devCmds.Cmd333, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Extra timer switch - ON'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd333, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Extra timer switch - OFF'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

-- Special weapons selector panel
	
	-- Drop lock switch guard
	addInputEntryKey({down = devCmds.Cmd370, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Drop lock switch guard - OPEN'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd370, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Drop lock switch guard - CLOSE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Drop lock switch
	addInputEntryKey({down = devCmds.Cmd373, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Drop lock switch - READY'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd373, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Drop lock switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- External stores rotary selector switch
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External stores rotary selector switch - SPL STORES'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('External stores rotary selector switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('External stores rotary selector switch - BOMBS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('External stores rotary selector switch - TANKS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('External stores rotary selector switch - TIP STORES'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('External stores rotary selector switch - UAR'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd901, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External stores rotary selector switch - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd901, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('External stores rotary selector switch - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Bomb toss selector switch
	addInputEntryKey({down = devCmds.Cmd377, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb toss selector switch - HI TOSS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd377, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb toss selector switch - LOW TOSS FUZING'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Special weapons emergency jettison button
	addInputEntryKey({down = devCmds.Cmd378, up = devCmds.Cmd378, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Special weapons emergency jettison button'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})


-- Special store monitor panel
	
	-- Selector switch
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Selector switch - OFF'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Selector switch - SAFE'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Selector switch - GND'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Selector switch - AIR'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Selector switch - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Selector switch - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- Warning light
	addInputEntryKey({down = devCmds.Cmd526, up = devCmds.Cmd526, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Warning light - PUSH'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd527, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Warning light - Increase'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd527, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Warning light - Decrease'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- DIM control knob
	addInputEntryKey({pressed = devCmds.Cmd529, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('DIM control knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd529, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('DIM control knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- LAMP TEST SWITCH button
	addInputEntryKey({down = devCmds.Cmd531, up = devCmds.Cmd531, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('LAMP TEST SWITCH button'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- Selector switch lock
	addInputEntryKey({down = devCmds.Cmd532, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Selector switch lock - SGA'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd532, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Selector switch lock - OS'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})

-- Gun firing override ground test switch
	addInputEntryKey({down = devCmds.Cmd470, up = devCmds.Cmd470, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Gun firing override ground test switch - EXTERNAL PURGE'), category = {_('Left console'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd469, up = devCmds.Cmd469, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Gun firing override ground test switch - NORMAL PURGE'), category = {_('Left console'), _('Weapons system')}})
	

-- Bomb release light
	addInputEntryKey({down = devCmds.Cmd25, up = devCmds.Cmd25, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Bomb release light - PUSH'), category = {_('Front structure'), _('Weapons system')}})
	addInputEntryKey({pressed = devCmds.Cmd26, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Bomb release light - Increase'), category = {_('Front structure'), _('Weapons system')}})
	addInputEntryKey({pressed = devCmds.Cmd26, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Bomb release light - Decrease'), category = {_('Front structure'), _('Weapons system')}})
	


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--IFF System------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- IFF control panel

	-- REPLY light
	addInputEntryKey({down = devCmds.Cmd485, up = devCmds.Cmd485, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('REPLY light - PUSH'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd486, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('REPLY light - Increase'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd486, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('REPLY light - Decrease'), category = {_('Right console'), _('IFF')}})
	
	-- TEST light
	addInputEntryKey({down = devCmds.Cmd488, up = devCmds.Cmd488, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('TEST light - PUSH'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd489, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('TEST light - Increase'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd489, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('TEST light - Decrease'), category = {_('Right console'), _('IFF')}})
	
	-- IFF mode selector
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('IFF mode selector - HOLD'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('IFF mode selector - A'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('IFF mode selector - B'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('IFF mode selector - ZERO'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('IFF mode selector - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('IFF mode selector - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- ON-OUT switch
	addInputEntryKey({down = devCmds.Cmd492, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('ON-OUT switch - ON'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd492, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('ON-OUT switch - OUT'), category = {_('Right console'), _('IFF')}})
	
	-- Audio light switch
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Audio light switch - AUDIO'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Audio light switch - OUT'), category = {_('Right console'), _('IFF')}})	
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Audio light switch - LIGHT'), category = {_('Right console'), _('IFF')}})
	
	-- M1 mode switch
	addInputEntryKey({down = devCmds.Cmd494, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M1 mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd494, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M1 mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd495, up = devCmds.Cmd495, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M1 mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- M2 mode switch
	addInputEntryKey({down = devCmds.Cmd496, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M2 mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd496, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M2 mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd497, up = devCmds.Cmd497, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M2 mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- M3/A mode switch
	addInputEntryKey({down = devCmds.Cmd498, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M3/A mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd498, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M3/A mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd499, up = devCmds.Cmd499, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M3/A mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- MC mode switch
	addInputEntryKey({down = devCmds.Cmd500, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('MC mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd500, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('MC mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd501, up = devCmds.Cmd501, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('MC mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- 1/P-OUT-MIC switch
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('1/P-OUT-MIC switch - MIC'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('1/P-OUT-MIC switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd503, up = devCmds.Cmd503, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('1/P-OUT-MIC switch - 1/P'), category = {_('Right console'), _('IFF')}})
	
	-- MASTER selector switch
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('MASTER selector switch - OFF'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('MASTER selector switch - STBY'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('MASTER selector switch - LOW'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('MASTER selector switch - NORM'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('MASTER selector switch - EMER'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('MASTER selector switch - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('MASTER selector switch - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- RAD TEST switch
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RAD TEST switch - RAD'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RAD TEST switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd503, up = devCmds.Cmd503, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('RAD TEST switch - RAD TEST'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector left outer knob
	addInputEntryKey({down = devCmds.Cmd507, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector left outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd507, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector left outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector left inner knob
	addInputEntryKey({down = devCmds.Cmd509, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector left inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd509, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector left inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector center outer knob
	addInputEntryKey({down = devCmds.Cmd511, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector center outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd511, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector center outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector center inner knob
	addInputEntryKey({down = devCmds.Cmd513, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector center inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd513, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector center inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector right outer knob
	addInputEntryKey({down = devCmds.Cmd515, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector right outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd515, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector right outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector right inner knob
	addInputEntryKey({down = devCmds.Cmd517, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector right inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd517, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector right inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Navigation System-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Position and homing indicator (PHI)
	
	-- Mode selector
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('PHI mode selector - DR SET'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('PHI mode selector - DR'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('PHI mode selector - IN'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('PHI mode selector - IN SET'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('PHI mode selector - TCN'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('PHI mode selector - TCN APP'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('PHI mode selector - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('PHI mode selector - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Grivation set knob
	addInputEntryKey({pressed = devCmds.Cmd932, up = devCmds.Cmd932, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Grivation set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd932, up = devCmds.Cmd932, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Grivation set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Distance set knob
	addInputEntryKey({pressed = devCmds.Cmd934, up = devCmds.Cmd934, cockpit_device_id  = devices.MAIN, value_pressed = 0.015, value_up = 0.0, name = _('Distance set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd934, up = devCmds.Cmd934, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Distance set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Bearing set knob
	addInputEntryKey({pressed = devCmds.Cmd936, up = devCmds.Cmd936, cockpit_device_id  = devices.MAIN, value_pressed = 0.015, value_up = 0.0, name = _('Bearing set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd936, up = devCmds.Cmd936, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Bearing set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})

-- PHI navigation control panel
	
	-- Station selector dial
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Station selector dial - 1'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.05, name = _('Station selector dial - 2'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Station selector dial - 3'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.15, name = _('Station selector dial - 4'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Station selector dial - 5'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.25, name = _('Station selector dial - 6'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Station selector dial - 7'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.35, name = _('Station selector dial - 8'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Station selector dial - 9'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.45, name = _('Station selector dial - 10'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Station selector dial - 11'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.55, name = _('Station selector dial - 12'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Station selector dial - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Station selector dial - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Station selector unit release button
	addInputEntryKey({down = devCmds.Cmd554, up = devCmds.Cmd554, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Station selector unit release button'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Mode sequence indicator light
	addInputEntryKey({down = devCmds.Cmd555, up = devCmds.Cmd555, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mode sequence indicator light - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd556, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Mode sequence indicator light - Increase'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd556, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Mode sequence indicator light - Decrease'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Wind speed set knob
	addInputEntryKey({down = devCmds.Cmd558, up = devCmds.Cmd558, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Wind speed set knob - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd559, up = devCmds.Cmd559, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Wind speed set knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd559, up = devCmds.Cmd559, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Wind speed set knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Wind direction set knob
	addInputEntryKey({down = devCmds.Cmd561, up = devCmds.Cmd561, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Wind direction set knob - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd562, up = devCmds.Cmd562, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Wind direction set knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd562, up = devCmds.Cmd562, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Wind direction set knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})

--Inertial navigator control panel

	-- MODE light
	addInputEntryKey({down = devCmds.Cmd567, up = devCmds.Cmd567, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('MODE light - PUSH'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd568, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('MODE light - Increase'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd568, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('MODE light - Decrease'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- HEAT light
	addInputEntryKey({down = devCmds.Cmd570, up = devCmds.Cmd570, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('HEAT light'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- Mode selector switch
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mode selector switch - OFF'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Mode selector switch - STBY'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Mode selector switch - ALIGN'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Mode selector switch - NAV'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Mode selector switch - COMP ONLY'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mode selector switch - Clockwise'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Mode selector switch - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- Invert align switch
	addInputEntryKey({down = devCmds.Cmd606, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Invert align switch - BRIGHT'), category = {_('Right wall'), _('Systems')}}) --Not sure what the function of this switch is
	addInputEntryKey({down = devCmds.Cmd606, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Invert align switch - DIM'), category = {_('Right wall'), _('Systems')}})

-- C-2G compass control panel
	
	-- DG-MAG switch
	addInputEntryKey({down = devCmds.Cmd564, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('DG-MAG switch - DG'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	addInputEntryKey({down = devCmds.Cmd564, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('DG-MAG switch - MAG'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	
	-- Synchronizing knob
	addInputEntryKey({pressed = devCmds.Cmd565, up = devCmds.Cmd565, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Synchronizing knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd565, up = devCmds.Cmd565, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Synchronizing knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})

-- Ground speed selector
	
	-- Ground speed selector knob
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ground speed selector knob - OFF'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Ground speed selector knob - 390'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Ground speed selector knob - 450'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Ground speed selector knob - 510'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Ground speed selector knob - 529'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Ground speed selector knob - 562'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.6, name = _('Ground speed selector knob - 596'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.7, name = _('Ground speed selector knob - T'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ground speed selector knob - Clockwise'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Ground speed selector knob - Counterclockwise'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	
	-- Ground speed selector switch
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ground speed selector switch - TAS'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ground speed selector switch - OFF'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})	
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Ground speed selector switch - VG'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})

--TACAN control panel
	
	-- Function selector switch
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Function selector switch - OFF'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Function selector switch - SBY'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Function selector switch - REC'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Function selector switch - T/R SHORT'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Function selector switch - T/R NORM'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd911, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Function selector switch - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd911, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Function selector switch - Counterclockwise'), category = {_('Right console'), _('TACAN')}})

	-- Channel selector outer knob
	addInputEntryKey({down = devCmds.Cmd913, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel selector outer knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd913, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel selector outer knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	
	-- Channel selector inner knob
	addInputEntryKey({down = devCmds.Cmd915, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel selector inner knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd915, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel selector inner knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	
	-- TACAN volume control knob
	addInputEntryKey({pressed = devCmds.Cmd917, cockpit_device_id  = devices.MAIN, value_pressed = 0.2, name = _('TACAN volume control knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({pressed = devCmds.Cmd917, cockpit_device_id  = devices.MAIN, value_pressed = -0.2, name = _('TACAN volume control knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryAxis({action = devCmds.Cmd916, name = _('TACAN volume control knob - Axis'), category = {_('Right console'), _('TACAN')}})
	
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Air Conditioning-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	
	-- Cockpit heat rheostat
	addInputEntryKey({pressed = devCmds.Cmd575, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cockpit heat rheostat - Clockwise'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd575, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cockpit heat rheostat - Counterclockwise'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch AUTO
	addInputEntryKey({down = devCmds.Cmd577, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit temperature mode selector switch - AUTO'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd577, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit temperature mode selector switch - MANUAL'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch COLD
	addInputEntryKey({down = devCmds.Cmd578, up = devCmds.Cmd578, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Cockpit temperature mode selector switch COLD'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch HOT
	addInputEntryKey({down = devCmds.Cmd579, up = devCmds.Cmd579, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Cockpit temperature mode selector switch HOT'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Pitot-pitch temp. probe heaters switch
	addInputEntryKey({down = devCmds.Cmd580, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitot-pitch and temperature probe heaters switch - PITOT-PITCH TEMP. PROBE'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd580, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitot-pitch and temperature probe heaters switch - OFF'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Ventilation suit blower switch
	addInputEntryKey({down = devCmds.Cmd581, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ventilation suit blower switch - FLYING SUIT'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd581, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ventilation suit blower switch - OFF'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Rain-remover switch guard
	addInputEntryKey({down = devCmds.Cmd620, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Rain-remover switch guard - OPEN'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd620, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Rain-remover switch guard - CLOSE'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Rain-remover switch
	addInputEntryKey({down = devCmds.Cmd621, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rain-remover switch - ON'), category = {_('Right console'), _('Rain-remover system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd621, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rain-remover switch - OFF'), category = {_('Right console'), _('Rain-remover system'), _('Heating control panel')}})

	-- Fresh air scoop lever
	addInputEntryKey({down = devCmds.Cmd602, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Fresh air scoop lever - Forward (open)'), category = {_('Right wall'), _('Air conditioning and pressurisation system')}})
	addInputEntryKey({down = devCmds.Cmd602, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Fresh air scoop lever - Aft (closed)'), category = {_('Right wall'), _('Air conditioning and pressurisation system')}})

	-- Eng/duct anti-ice switch
	addInputEntryKey({down = devCmds.Cmd56, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Eng/duct anti-ice switch - ON'), category = {_('Left forward panel'), _('Anti-ice')}})
	addInputEntryKey({down = devCmds.Cmd56, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Eng/duct anti-ice switch - OFF'), category = {_('Left forward panel'), _('Anti-ice')}})

	-- Canopy defogger knob
	addInputEntryKey({pressed = devCmds.Cmd164, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Canopy defogger knob - Increase'), category = {_('Right forward panel'), _('Defogger system')}})
	addInputEntryKey({pressed = devCmds.Cmd164, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Canopy defogger knob - Decrease'), category = {_('Right forward panel'), _('Defogger system')}})
	
-- Oxygen control panel
	
	-- Supply lever
	addInputEntryKey({down = devCmds.Cmd471, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Supply lever - ON'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd471, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Supply lever - OFF'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Diluter lever
	addInputEntryKey({down = devCmds.Cmd472, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Diluter lever - 100% OXYGEN'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd472, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Diluter lever - NORMAL OXYGEN'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Emergency lever
	addInputEntryKey({down = devCmds.Cmd473, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Emergency lever - EMERGENCY'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd473, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Emergency lever - NORMAL'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd474, up = devCmds.Cmd474, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Emergency lever - TEST MASK'), category = {_('Right console'), _('Oxygen system')}})


-- Suit pressure valve control panel
	
	-- Pressure suit oxygen supply lever
	addInputEntryKey({down = devCmds.Cmd475, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pressure suit oxygen supply lever - ON'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd475, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pressure suit oxygen supply lever - OFF'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Low pressure warning light
	addInputEntryKey({down = devCmds.Cmd476, up = devCmds.Cmd476, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Low pressure warning light - PUSH'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd477, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Low pressure warning light - Increase'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd477, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Low pressure warning light - Decrease'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Face plate heat rheostat
	addInputEntryKey({pressed = devCmds.Cmd479, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Face plate heat rheostat - Clockwise'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd479, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Face plate heat rheostat - Counterclockwise'), category = {_('Right console'), _('Oxygen system')}})

	-- Anti-G suit valve
	addInputEntryKey({down = devCmds.Cmd184, up = devCmds.Cmd184, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Anti-G suit valve'), category = {_('Left console'), _('Anti-G suit')}})
	

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Circuit Breakers-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Right console breakers panel

	-- Warning lights breaker
	addInputEntryKey({down = devCmds.Cmd592, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Warning lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd592, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Warning lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Seat actuator breaker
	addInputEntryKey({down = devCmds.Cmd593, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Seat actuator breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd593, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Seat actuator breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Oxygen indication breaker
	addInputEntryKey({down = devCmds.Cmd594, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Oxygen indication breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd594, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Oxygen indication breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Air conditioning breaker
	addInputEntryKey({down = devCmds.Cmd595, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Air conditioning breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd595, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Air conditioning breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Cockpit flood lights breaker
	addInputEntryKey({down = devCmds.Cmd596, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit flood lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd596, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit flood lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Pitot heat breaker
	addInputEntryKey({down = devCmds.Cmd597, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitot heat breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd597, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitot heat breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Rain remover breaker
	addInputEntryKey({down = devCmds.Cmd598, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rain remover breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd598, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rain remover breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Cockpit spot lights breaker
	addInputEntryKey({down = devCmds.Cmd599, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit spot lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd599, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit spot lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Cockpit lights breaker
	addInputEntryKey({down = devCmds.Cmd600, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	addInputEntryKey({down = devCmds.Cmd600, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Windshield defog breaker
	addInputEntryKey({down = devCmds.Cmd601, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Windshield defog breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd601, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Windshield defog breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})


-- Circuit breakers lateral panel
	
	-- Firing breaker
	addInputEntryKey({down = devCmds.Cmd430, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Firing breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd430, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Firing breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Camera breaker
	addInputEntryKey({down = devCmds.Cmd431, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Camera breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd431, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Camera breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Inlet air breaker
	addInputEntryKey({down = devCmds.Cmd432, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Inlet air breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd432, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Inlet air breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Radar dehydrator breaker
	addInputEntryKey({down = devCmds.Cmd433, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Radar dehydrator breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd433, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Radar dehydrator breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Engine duct anti-ice control forward breaker
	addInputEntryKey({down = devCmds.Cmd434, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Engine duct anti-ice control forward breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd434, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Engine duct anti-ice control forward breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Engine duct anti-ice control aft breaker
	addInputEntryKey({down = devCmds.Cmd435, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Engine duct anti-ice control aft breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd435, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Engine duct anti-ice control aft breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Stick shaker breaker
	addInputEntryKey({down = devCmds.Cmd436, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Stick shaker breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd436, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Stick shaker breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Rudder/aileron limit control breaker
	addInputEntryKey({down = devCmds.Cmd437, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rudder/aileron limit control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd437, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rudder/aileron limit control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- External tank fuel transfer breaker
	addInputEntryKey({down = devCmds.Cmd438, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External tank fuel transfer breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd438, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External tank fuel transfer breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear control breaker
	addInputEntryKey({down = devCmds.Cmd439, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd439, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear warning breaker
	addInputEntryKey({down = devCmds.Cmd440, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear warning breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd440, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear warning breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear indication breaker
	addInputEntryKey({down = devCmds.Cmd441, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear indication breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd441, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear indication breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})


-- Circuit breakers panel
	
	-- Landing lights breaker
	addInputEntryKey({down = devCmds.Cmd442, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing lights breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd442, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing lights breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Anti-collision beacon breaker
	addInputEntryKey({down = devCmds.Cmd443, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-collision beacon breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd443, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-collision beacon breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Speedbrakes breaker
	addInputEntryKey({down = devCmds.Cmd444, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Speedbrakes breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd444, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Speedbrakes breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Anti-skid breaker
	addInputEntryKey({down = devCmds.Cmd445, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-skid breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd445, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-skid breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Flap position breaker
	addInputEntryKey({down = devCmds.Cmd446, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Flap position breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd446, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Flap position breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Bomb arming breaker
	addInputEntryKey({down = devCmds.Cmd447, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb arming breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd447, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb arming breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Weapon arming breaker
	addInputEntryKey({down = devCmds.Cmd448, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Weapon arming breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd448, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Weapon arming breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- UAR warn breaker
	addInputEntryKey({down = devCmds.Cmd449, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UAR warn breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd449, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('UAR warn breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Trim control breaker
	addInputEntryKey({down = devCmds.Cmd450, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Trim control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd450, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Trim control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})

	-- Nose wheel steering breaker
	addInputEntryKey({down = devCmds.Cmd451, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Nose wheel steering breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd451, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Nose wheel steering breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Ejection seat----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

	-- Ejection handle
	addInputEntryKey({down = iCommandPlaneEject,													name = _('Eject (3 times)'),						category = _('Ejection seat')},
		{{key = 'E', reformers = {'LCtrl'}}})

	-- Seat height adjustment actuator switch
	addInputEntryKey({down = devCmds.Cmd170, up = devCmds.Cmd170, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Seat height adjustment actuator switch - UP'), category = {_('Ejection seat')}})
	addInputEntryKey({down = devCmds.Cmd171, up = devCmds.Cmd171, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Seat height adjustment actuator switch - DOWN'), category = {_('Ejection seat')}})

	-- Upper firing handle
	addInputEntryKey({down = devCmds.Cmd172, up = devCmds.Cmd172, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Upper firing handle (left)'), category = {_('Ejection seat')}})
	addInputEntryKey({down = devCmds.Cmd173, up = devCmds.Cmd173, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Upper firing handle (right)'), category = {_('Ejection seat')}})

	-- Lower firing handle
	addInputEntryKey({down = devCmds.Cmd174, up = devCmds.Cmd174, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Lower firing handle'), category = {_('Ejection seat')}})

	-- Upper firing handle safety pin
	addInputEntryKey({pressed = devCmds.Cmd175, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Upper firing handle safety pin INSTALL'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd175, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Upper firing handle safety pin REMOVE'),	category = {_('Ejection seat')}})

	-- Lower firing handle safety pin
	addInputEntryKey({pressed = devCmds.Cmd176, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Lower firing handle safety pin INSTALL'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd176, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Lower firing handle safety pin REMOVE'),	category = {_('Ejection seat')}})

	-- Go forward lever
	addInputEntryKey({pressed = devCmds.Cmd179, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Go forward lever - Forward'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd179, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Go forward lever - Aft'),	category = {_('Ejection seat')}})

	-- Manual override handle
	addInputEntryKey({pressed = devCmds.Cmd180, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Manual override handle - Down'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd180, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Manual override handle - Up'),	category = {_('Ejection seat')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Electronic Warfare-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- EL-70/73 RWR lights panel

	-- EL-70 light
	addInputEntryKey({down = devCmds.Cmd610, up = devCmds.Cmd610, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70 light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd611, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70 light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd611, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70 light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- FAIL light
	addInputEntryKey({down = devCmds.Cmd613, up = devCmds.Cmd613, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('FAIL light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd614, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('FAIL light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd614, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('FAIL light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- EL-73 light
	addInputEntryKey({down = devCmds.Cmd616, up = devCmds.Cmd616, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-73 light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd617, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-73 light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd617, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-73 light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- EL-70/73 RWR lights panel fold forward
	addInputEntryKey({pressed = devCmds.Cmd619, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('EL-70/73 RWR lights panel fold forward - Unfold'),	category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd619, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('EL-70/73 RWR lights panel fold forward - Fold'),	category = {_('Instrument panel'), _('RWR')}})


-- EL-70/EL-73 RWR control panel

	-- EL-70/EL-73 volume control knob
	addInputEntryKey({pressed = devCmds.Cmd620, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70/EL-73 volume control knob - Clockwise'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd620, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70/EL-73 volume control knob - Counterclockwise'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 fail light/reset button
	addInputEntryKey({down = devCmds.Cmd621, up = devCmds.Cmd621, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70/EL-73 fail light/reset button - PUSH'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd622, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70/EL-73 fail light/reset button - Increase'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd622, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70/EL-73 fail light/reset button - Decrease'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 test/lamp test switch
	addInputEntryKey({down = devCmds.Cmd625, up = devCmds.Cmd625, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70/EL-73 test/lamp test switch - LAMP TEST'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd624, up = devCmds.Cmd624, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('EL-70/EL-73 test/lamp test switch - TEST'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 power switch
	addInputEntryKey({down = devCmds.Cmd626, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-70/EL-73 power switch - PWR ON'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd626, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-70/EL-73 power switch - OFF'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70 mode selector switch
	addInputEntryKey({down = devCmds.Cmd627, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-70 mode selector switch - ACTV'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd627, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-70 mode selector switch - WRNG'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-73 mode selector switch
	addInputEntryKey({down = devCmds.Cmd628, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-73 mode selector switch - ACTV'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd628, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-73 mode selector switch - WRNG'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})


-- Countermeasures

	-- Countermeasure release
	addInputEntryKey({down = devCmds.Cmd820, up = devCmds.Cmd820, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Countermeasure release button'), category = {_('Front structure'), _('Countermeasures'), _('*Essential binds*')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Lighting Controls-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Exterior Lights

	-- Exterior lights steady-off-flash
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Exterior lights steady-off-flash switch - FLASH'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Exterior lights steady-off-flash switch - OFF'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})	
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Exterior lights steady-off-flash switch - STEADY'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})

	-- Exterior lights dim-bright switch
	addInputEntryKey({down = devCmds.Cmd587, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Exterior lights dim-bright switch - BRIGHT'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})
	addInputEntryKey({down = devCmds.Cmd587, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Exterior lights dim-bright switch - DIM'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})

	-- Landing-taxi light switch
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing-taxi light switch - LANDING'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L'}})
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing-taxi light switch - OFF'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L', reformers = {"LShift"}}})
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Landing-taxi light switch - TAXI'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L', reformers = {"LCtrl"}}})

	-- Anti-collision light switch
	addInputEntryKey({down = devCmds.Cmd981, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-collision light switch - ON'), category = {_('Front structure'), _('Exterior lighting')}})
	addInputEntryKey({down = devCmds.Cmd981, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-collision light switch - OFF'), category = {_('Front structure'), _('Exterior lighting')}})


	-- Storm lights switch
	addInputEntryKey({down = devCmds.Cmd144, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Storm lights switch - ON'), category = {_('Right forward panel'), _('Exterior lighting')}})
	addInputEntryKey({down = devCmds.Cmd144, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Storm lights switch - OFF'), category = {_('Right forward panel'), _('Exterior lighting')}})

-- Cockpit Lighting

	-- Interior instrument knob
	addInputEntryKey({pressed = devCmds.Cmd582, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior instrument knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd582, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior instrument knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})

	-- Interior console knob
	addInputEntryKey({pressed = devCmds.Cmd584, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior console knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd584, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior console knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})

	-- Interior flood knob
	addInputEntryKey({pressed = devCmds.Cmd588, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior flood knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd588, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior flood knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})


-- Instrument spotlights

	-- Pitch trim indicator spotlight
	addInputEntryKey({pressed = devCmds.Cmd630, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Pitch trim indicator spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd630, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Pitch trim indicator spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Turn and slip indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd631, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Turn and slip indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd631, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Turn and slip indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Turn and slip indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd632, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Turn and slip indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd632, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Turn and slip indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Accelerometer upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd633, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Accelerometer upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd633, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Accelerometer upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Accelerometer lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd634, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Accelerometer lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd634, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Accelerometer lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd635, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd635, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd636, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd636, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd637, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd637, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Arresting hook release button spotlight
	-- addInputEntryKey({pressed = devCmds.Cmd638, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Arresting hook release button spotlight - Clockwise'), category = {_('Front structure'), _('Interior lighting')}}) -- MODELLED AS A FIXED DEVICE
	-- addInputEntryKey({pressed = devCmds.Cmd638, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Arresting hook release button spotlight - Counterclockwise'), category = {_('Front structure'), _('Interior lighting')}}) -- MODELLED AS A FIXED DEVICE

	-- Radioaltimeter upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd639, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radioaltimeter upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd639, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radioaltimeter upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Radioaltimeter lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd640, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radioaltimeter lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radioaltimeter lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Automatic pitch control system indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd641, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Automatic pitch control system indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd641, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Automatic pitch control system indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Automatic pitch control system indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd642, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Automatic pitch control system indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd642, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Automatic pitch control system indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Vertical velocity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd643, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Vertical velocity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd643, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Vertical velocity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Vertical velocity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd644, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Vertical velocity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd644, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Vertical velocity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd645, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd645, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd646, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd646, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd647, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd647, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd648, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd648, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd649, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd649, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd650, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd650, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd651, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd651, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd652, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd652, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd653, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd653, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- EGT gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd654, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EGT gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd654, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EGT gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oil pressure gage upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd655, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oil pressure gage upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd655, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oil pressure gage upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oil pressure gage lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd656, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oil pressure gage lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd656, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oil pressure gage lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Compressor inlet temperature gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd657, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Compressor inlet temperature gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd657, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Compressor inlet temperature gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Exhaust nozzle position indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd658, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Exhaust nozzle position indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd658, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Exhaust nozzle position indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Exhaust nozzle position indicator left spotlight
	addInputEntryKey({pressed = devCmds.Cmd659, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Exhaust nozzle position indicator left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd659, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Exhaust nozzle position indicator left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Fuel flow indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd660, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Fuel flow indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd660, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Fuel flow indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Fuel flow indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd661, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Fuel flow indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd661, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Fuel flow indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Right forward panel upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd662, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Right forward panel upper spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd662, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Right forward panel upper spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Right forward panel lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd663, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Right forward panel lower spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd663, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Right forward panel lower spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Cabin altimeter upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd664, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cabin altimeter upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd664, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cabin altimeter upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Cabin altimeter lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd665, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cabin altimeter lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd665, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cabin altimeter lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- No. 1 hydraulic system pressure gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd666, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('No. 1 hydraulic system pressure gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd666, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('No. 1 hydraulic system pressure gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- No. 2 hydraulic system pressure gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd667, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('No. 2 hydraulic system pressure gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd667, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('No. 2 hydraulic system pressure gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd668, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd668, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd669, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd669, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd670, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd670, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- External fuel quantity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd671, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('External fuel quantity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd671, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('External fuel quantity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- External fuel quantity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd672, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('External fuel quantity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd672, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('External fuel quantity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oxygen quantity gage upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd673, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oxygen quantity gage upper spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd673, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oxygen quantity gage upper spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Oxygen quantity gage lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd674, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oxygen quantity gage lower spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd674, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oxygen quantity gage lower spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Axes-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


	--addInputEntryAxis({action = iCommandPlaneRoll, 				name = _('Roll')},
	--	defaultDeviceAssignmentFor("roll"))

	addInputEntryAxis({action = globCmds.Cmd35, 					name = _('Roll')},
		defaultDeviceAssignmentFor("roll"))
		
	--addInputEntryAxis({action = iCommandPlanePitch, 				name = _('Pitch')},
	--	defaultDeviceAssignmentFor("pitch"))

	addInputEntryAxis({action = globCmds.Cmd34,						name = _('Pitch')},
		defaultDeviceAssignmentFor("pitch"))
	
	--addInputEntryAxis({action = iCommandPlaneRudder, 				name = _('Rudder')},
		--	defaultDeviceAssignmentFor("rudder"))

	addInputEntryAxis({action = globCmds.Cmd36, 					name = _('Rudder')},
		defaultDeviceAssignmentFor("rudder"))

	addInputEntryAxis({action = iCommandPlaneThrustCommon, 			name = _('Throttle')},
		defaultDeviceAssignmentFor("thrust"))


-- Wheel brake axes

addInputEntryAxis({action = iCommandLeftWheelBrake,        		name = _('Wheel Brake Left')})
addInputEntryAxis({action = iCommandRightWheelBrake,       		name = _('Wheel Brake Right')})
addInputEntryAxis({action = iCommandWheelBrake,       	 		name = _('Wheel Brakes Both')})


----------------------------------------------------------------
----------------------------------------------------------------

local resJoint
if isJoystick(deviceName) then
	resJoint = external_profile("Config/Input/Aircrafts/common_joystick_binding.lua")
	join(resJoint.axisCommands, res.axisCommands)
else
	resJoint = external_profile("Config/Input/Aircrafts/common_keyboard_binding.lua")
end

join(resJoint.keyCommands, res.keyCommands)

return resJoint
local cpt_cmn_folder = folder.."../../../Cockpit/Common/"
dofile(cpt_cmn_folder.."devices_common.lua")
dofile(cpt_cmn_folder.."command_defs.lua")
dofile(folder.."../../../Tools.lua")
dofile(folder.."../../input_tools.lua")

local res
if isJoystick(deviceName) then
	res = {keyCommands = {}, axisCommands = {}}
else
	res = {keyCommands = {}}
end
	
local function addInputEntryKey(defs, keyb_combos, joy_combos)
	addInputEntryKeyCmn(res.keyCommands, deviceName, defs, keyb_combos, joy_combos)
end

local function addInputEntryAxis(defs, combos)
	addInputEntryAxisCmn(res.axisCommands, deviceName, defs, combos)
end

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- General--------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


	--Toggle Pilot Body
	addInputEntryKey({down = iCommandCockpitShowPilotOnOff, 										name = _('Show Pilot Body'), 			category = _('General')},
	{{key = 'P', reformers = {'RShift'}}})
	
	-- Pilot Visor Toggle
	addInputEntryKey({down = globCmds.Cmd45, cockpit_device_id = devices.MAIN, name = _('Toggle Visor Up/Down'), category =_('General')},
		{{key = 'H'}})

	
	-- Autostart
	addInputEntryKey({down = iCommandEnginesStart, 													name = ('Auto Start'), 								category = _('Cheat')},
		{{key = 'Home',  reformers = {'LWin'}}})																				
	addInputEntryKey({down = iCommandEnginesStop,  													name = ('Auto Stop') , 								category = _('Cheat')},
		{{key = 'End' ,  reformers = {'LWin'}}})

	-- Service hatches
	addInputEntryKey({down = globCmds.Cmd42, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Open/Close'), 	category = {_('Misc')}})
	addInputEntryKey({down = globCmds.Cmd43, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Open'), 		category = {_('Misc')}})
	addInputEntryKey({down = globCmds.Cmd44, cockpit_device_id = devices.MAIN, 						name = _('Service hatches - Close'), 		category = {_('Misc')}})

	-- Camera Transpose Mode
	addInputEntryKey({down = iCommandViewTransposeModeOn, up = iCommandViewTransposeModeOff, 		name = _('Camera transpose mode (press and hold)'), category = _('View Cockpit')},
		{{key = 'F1', reformers = {'LShift'}}})
	
	-- Visual Recon Mode
	addInputEntryKey({down = iCommand_ExplorationStart, 											name = _('Enable visual recon mode'), 				category = _('View Cockpit')})

-- Communications

	-- Communications Menu
	addInputEntryKey({down = devCmds.Cmd605, up = devCmds.Cmd605, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Communication menu - Ground Crew (Intercom)'), 	category = {_('Radio system'), ('UHF Radio')},
	{{key = '\\', reformers = {'RAlt'}}}})

	-- Ground crew button
	addInputEntryKey({down = devCmds.Cmd605, up = devCmds.Cmd605, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Ground crew button'), category = {_('Right console'), _('Interphone')}})

	-- Push-to-talk button (Voice Chat)
	addInputEntryKey({down = iCommandVoIPRadioPushToTalkEnableDisableVoice, up = iCommandVoIPRadioPushToTalkEnableDisableVoice, value_down = 1, value_up = 0, name = _('Push-to-talk button (Voice Chat)'), category = {_('Radio system')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Flight Controls--------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Control stick

	-- Stick hide/unhide
	addInputEntryKey({down = devCmds.Cmd2,  cockpit_device_id = devices.MAIN, value_down = 1.0, 	name = _('Show/Hide Flight Stick'), 	category = {_('Stick')}})

	-- Stick movement
	addInputEntryKey({down = iCommandPlaneUpStart, 			up = iCommandPlaneUpStop, 			name = _('Aircraft Pitch Down'), 		category = _('Flight Control')},
		{{key = 'Up'}})	
	addInputEntryKey({down = iCommandPlaneDownStart,		up = iCommandPlaneDownStop,			name = _('Aircraft Pitch Up'),			category = _('Flight Control')},	
		{{key = 'Down'}})	
	addInputEntryKey({down = iCommandPlaneLeftStart,		up = iCommandPlaneLeftStop,			name = _('Aircraft Bank Left'),			category = _('Flight Control')},
		{{key = 'Left'}})	
	addInputEntryKey({down = iCommandPlaneRightStart,		up = iCommandPlaneRightStop,		name = _('Aircraft Bank Right'),		category = _('Flight Control')},
		{{key = 'Right'}})
	
	-- Trim
	addInputEntryKey({pressed = iCommandPlaneTrimUp,		up = iCommandPlaneTrimStop, 		name = _('Trim: Nose Up'),				category = _('Stick'), _('Flight Control'), _('*Essential binds*')}, 
		{{key = '.', reformers = {'RCtrl'}}})
	addInputEntryKey({pressed = iCommandPlaneTrimDown,		up = iCommandPlaneTrimStop, 		name = _('Trim: Nose Down'),			category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = ';', reformers = {'RCtrl'}}})	
	addInputEntryKey({pressed = iCommandPlaneTrimLeft,		up = iCommandPlaneTrimStop,			name = _('Trim: Left Wing Down'),		category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = ',', reformers = {'RCtrl'}}})	
	addInputEntryKey({pressed = iCommandPlaneTrimRight,		up = iCommandPlaneTrimStop, 		name = _('Trim: Right Wing Down'),		category = _('Stick'), _('Flight Control'), _('*Essential binds*')},
		{{key = '/', reformers = {'RCtrl'}}})

	-- Droppable stores release button (Pickle Switch)
	addInputEntryKey({down = devCmds.Cmd251, up = devCmds.Cmd251, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Droppable stores release button (Pickle Switch)'), category = {_('Stick'), _('*Essential binds*')}},
		{{key = 'Space', reformers = {"RAlt"}}})
	
	-- Trigger switch
	addInputEntryKey({down = devCmds.Cmd250, up = devCmds.Cmd250, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Trigger second detent'), category = {_('Stick'), _('*Essential binds*')}},
		{{key = 'Space'}})
	
	-- Radar action reject button
	addInputEntryKey({down = devCmds.Cmd14, up = devCmds.Cmd14, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Action-Reject Switch'), category = {_('Stick'), _('Radar'), _('*Essential binds*')}})

	-- Nose wheel steering button
	addInputEntryKey({down = devCmds.Cmd15, up = devCmds.Cmd15, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Nose wheel steering button'), category = {_('Stick'), _('Hydraulic system'), _('*Essential binds*')}})

	-- Autopilot/APC disengage switch
	addInputEntryKey({down = devCmds.Cmd16, up = devCmds.Cmd16, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Autopilot Emergency Disengage Switch'), category = {_('Stick'), _('Autopilot'), _('APC system'), _('*Essential binds*')}})


-- Throttle lever

	-- Throttle
	addInputEntryKey({pressed = iCommandThrottleIncrease, 	up = iCommandThrottleStop,  			name = _('Throttle Up'),				category = {_('Throttle lever'), _('Flight Control'), _('Engine'), _('*Essential binds*')}},
		{{key = 'Num+'}})		
	addInputEntryKey({pressed = iCommandThrottleDecrease, 	up = iCommandThrottleStop, 				name = _('Throttle Down'),				category = {_('Throttle lever'), _('Flight Control'), _('Engine'), _('*Essential binds*')}},
		{{key = 'Num-'}})		

	-- Microphone button
	addInputEntryKey({down = devCmds.Cmd349, up = devCmds.Cmd349, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Microphone button'), category = {_('Throttle lever'), _('UHF Radio'), _('*Essential binds*')}},
		{{key = 'T'}})

	-- Airbrake
	addInputEntryKey({down = iCommandPlaneAirBrake,			up = iCommandPlaneAirBrake, 			name = _('Airbrake'),							category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B'}})
	addInputEntryKey({down = iCommandPlaneAirBrakeOn,		up = iCommandPlaneAirBrakeOn, 			name = _('Airbrake On Unstable'),				category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B', reformers = {'LShift'}}})
	addInputEntryKey({down = iCommandPlaneAirBrakeOff,		up = iCommandPlaneAirBrakeOff,			name = _('Airbrake Off Unstable'),				category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}},
		{{key = 'B', reformers = {'LCtrl'}}})
	addInputEntryKey({pressed = devCmds.Cmd680, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake On'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})
	addInputEntryKey({pressed = devCmds.Cmd681, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake Off'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})
	addInputEntryKey({pressed = devCmds.Cmd682, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airbrake Neutral'), category = {_('Throttle lever'), _('Flight Control'), _('*Essential binds*')}})

-- Throttle cut/idle
	addInputEntryKey({down = devCmds.Cmd37, up = devCmds.Cmd37, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - toggle Cut/Idle'), category = {_('Left console'), _('Engine')}},
	{{key = 'I'}})
	addInputEntryKey({down = devCmds.Cmd32, up = devCmds.Cmd32, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - Cut'), category = {_('Left console'), _('Engine')}},
	{{key = 'I', reformers = {"LCtrl"}}})
	addInputEntryKey({down = devCmds.Cmd32, up = devCmds.Cmd32, cockpit_device_id = devices.MAIN, value_down = 0.75, value_up = 0.0, name = _('Throttle Cut/Idle switch - Idle'), category = {_('Left console'), _('Engine')}},
	{{key = 'I', reformers = {"LShift"}}})
	addInputEntryKey({down = devCmds.Cmd33, up = devCmds.Cmd33, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Throttle Cut/Idle switch - Cut while held pressed'), category = {_('Left console'), _('Engine')}},
	{{key = 'I', reformers = {"LAlt"}}})	

-- Rudder Pedals

	-- Rudder
	addInputEntryKey({down = iCommandPlaneLeftRudderStart,	up = iCommandPlaneLeftRudderStop,		name = _('Aircraft Rudder Left'),		category = _('Flight Control')},
		{{key = 'Z'}})		
	addInputEntryKey({down = iCommandPlaneRightRudderStart,	up = iCommandPlaneRightRudderStop,		name = _('Aircraft Rudder Right'),		category = _('Flight Control')},
		{{key = 'X'}})

	-- Wheelbrakes
	addInputEntryKey({down = iCommandPlaneWheelBrakeOn, up = iCommandPlaneWheelBrakeOff, 			name = _('Wheel Brake On'),				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'W'}})
	addInputEntryKey({down = iCommandPlaneWheelBrakeLeftOn, up = iCommandPlaneWheelBrakeLeftOff, 	name = _('Wheel Brake Left On/Off'), 				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'X', reformers = {'LCtrl'}}})
	addInputEntryKey({down = iCommandPlaneWheelBrakeRightOn, up = iCommandPlaneWheelBrakeRightOff, 	name = _('Wheel Brake Right On/Off'), 				category = _('Wheel brake system'), _('*Essential binds*')},
		{{key = 'X', reformers = {'LAlt'}}})
	
-- Anti-skid switch
	addInputEntryKey({down = devCmds.Cmd114, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-skid switch - ON'), category = {_('Left forward panel'), _('Anti-skid')}})
	addInputEntryKey({down = devCmds.Cmd114, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-skid switch - OFF'), category = {_('Left forward panel'), _('Anti-skid')}})	
	
	-- Rudder trim
	--addInputEntryKey({pressed = iCommandPlaneTrimLeftRudder,	up = iCommandPlaneTrimStop, 		name = _('Trim: Rudder Left'),			category = _('Flight Control')},
	--	{{key = 'Z', reformers = {'RCtrl'}}})		
	--addInputEntryKey({pressed = iCommandPlaneTrimRightRudder,	up = iCommandPlaneTrimStop, 		name = _('Trim: Rudder Right'),			category = _('Flight Control')},
	--	{{key = 'X', reformers = {'RCtrl'}}})		

	-- Rudder trim switch
	addInputEntryKey({down = devCmds.Cmd3, up = devCmds.Cmd3, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Rudder trim switch - LEFT'), category = {_('Left console'), _('Flight Control')}},
		{{key = 'Z', reformers = {'RCtrl'}}})
	addInputEntryKey({down = devCmds.Cmd4, up = devCmds.Cmd4, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Rudder trim switch - RIGHT'), category = {_('Left console'), _('Flight Control')}},
		{{key = 'X', reformers = {'RCtrl'}}})



-- Auxiliary trim control panel
	
	-- Auxiliary trim control switch (roll)
	addInputEntryKey({down = devCmds.Cmd211, up = devCmds.Cmd211, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Auxiliary trim control switch (roll) - RIGHT'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd210, up = devCmds.Cmd210, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Auxiliary trim control switch (roll) - LEFT'), category = {_('Flight Control'), _('Left console')}})
	
	-- Auxiliary trim control switch (pitch)
	addInputEntryKey({down = devCmds.Cmd212, up = devCmds.Cmd212, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Auxiliary trim control switch (pitch) - DOWN'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd213, up = devCmds.Cmd213, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Auxiliary trim control switch (pitch) - UP'), category = {_('Flight Control'), _('Left console')}})

	-- Auxiliary trim selector switch guard
	addInputEntryKey({down = devCmds.Cmd208, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Auxiliary trim selector switch guard - OPEN'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd208, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Auxiliary trim selector switch guard - CLOSE'), category = {_('Flight Control'), _('Left console')}})
	
	-- Auxiliary trim selector switch
	addInputEntryKey({down = devCmds.Cmd209, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Auxiliary trim selector switch - STICK TRIM'), category = {_('Flight Control'), _('Left console')}})
	addInputEntryKey({down = devCmds.Cmd209, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Auxiliary trim selector switch - AUX TRIM'), category = {_('Flight Control'), _('Left console')}})
	
-- Stick shaker motoring ground test switch
	addInputEntryKey({down = devCmds.Cmd468, up = devCmds.Cmd468, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Stick shaker motoring ground test switch'), category = {_('Left console'), _('Flight Control')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Auxilliary Flight Controls-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Slat/flap					
	addInputEntryKey({down = iCommandPlaneFlaps,													name = _('Slat/Flap lever - one step up/down'),		category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F'}})
	addInputEntryKey({down = iCommandPlaneFlapsOn,													name = _('Slat/Flap lever - one step down'),		category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F', reformers = {'LShift'}}})
	addInputEntryKey({down = iCommandPlaneFlapsOff,													name = _('Slat/Flap lever - one step up'),			category = {_('Throttle quadrant'), _('Flight Control'), _('Hydraulic system'), _('*Essential binds*')}},
		{{key = 'F', reformers = {'LCtrl'}}})

-- Flap assymetry panel
	
	-- Event button
	addInputEntryKey({down = devCmds.Cmd85, up = devCmds.Cmd85, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Event button'), category = {_('Instrument panel'), _('Systems')}}) --Also not sure what this does
	
	-- Flap asymmetry warning light
	addInputEntryKey({down = devCmds.Cmd86, up = devCmds.Cmd86, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Flap asymmetry warning light - PUSH'), category = {_('Instrument panel'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd87, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Flap asymmetry warning light - Increase'), category = {_('Instrument panel'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd87, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Flap asymmetry warning light - Decrease'), category = {_('Instrument panel'), _('Warning Lights')}})
	
-- Landing gear

	--Landing Gear Up/Down
	addInputEntryKey({down = iCommandPlaneGear,														name = _('Landing Gear Up/Down'),					category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},                   
		{{key = 'G'}})
	
	--Landing Gear Up
	addInputEntryKey({down = iCommandPlaneGearUp,													name = _('Landing Gear Up'),						category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},
		{{key = 'G', reformers = {'LCtrl'}}})
	
	--Landing Gear Down
	addInputEntryKey({down = iCommandPlaneGearDown,													name = _('Landing Gear Down'),						category = _('Left forward panel'), _('Hydraulic system'), _('Landing gear'), _('*Essential binds*')},
		{{key = 'G', reformers = {'LShift'}}})

	-- Landing gear lever uplock
	addInputEntryKey({down = devCmds.Cmd113, up = devCmds.Cmd113, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Landing gear lever uplock'), category = {_('Left forward panel'), _('Landing gear')}})
	
	-- Down-lock mech override button
	addInputEntryKey({down = devCmds.Cmd112, up = devCmds.Cmd112, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Down-lock mech override button'), category = {_('Left forward panel'), _('Landing gear')}})
	
	-- Manual landing gear release handle
	addInputEntryKey({down = devCmds.Cmd119, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Manual landing gear release handle - Pull'), category = {_('Instrument panel'), _('Landing gear')}})
	addInputEntryKey({down = devCmds.Cmd119, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Manual landing gear release handle - Push'), category = {_('Instrument panel'), _('Landing gear')}})



-- Arresting hook
	
	-- Arresting hook release button
	addInputEntryKey({down = devCmds.Cmd342, up = devCmds.Cmd342, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Arresting hook release button'), category = {_('Front structure'), _('Arresting hook')}})
	
	-- Arresting hook indicator light
	addInputEntryKey({down = devCmds.Cmd345, up = devCmds.Cmd345, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Arresting hook indicator light - PUSH'), category = {_('Front structure'), _('Arresting hook')}})
	addInputEntryKey({pressed = devCmds.Cmd346, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Arresting hook indicator light - Increase'), category = {_('Front structure'), _('Arresting hook')}})
	addInputEntryKey({pressed = devCmds.Cmd346, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Arresting hook indicator light - Decrease'), category = {_('Front structure'), _('Arresting hook')}})

-- Drag chute 
	
	-- Drag Chute Handle
	addInputEntryKey({down = devCmds.Cmd340, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Drag chute handle - Pull'), category = _('Instrument panel'), _('Drag chute system'), _('*Essential binds*')},
	{{key = 'P'}})
	addInputEntryKey({down = devCmds.Cmd340, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Drag chute handle - Push'), category = _('Instrument panel'), _('Drag chute system'), _('*Essential binds*')})



-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--ZELL-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	
	-- ZELL Raise to position
	addInputEntryKey({down = iCommandPlaneErectZELL,	name = _('ZELL raise To start position'),	                category = {_('ZELL')}})
	
	-- ZELL Launch
	addInputEntryKey({down = devCmds.Cmd980, up = devCmds.Cmd980,	cockpit_device_id = devices.MAIN, value_down = 1.0,	 value_up = 0.0, name = _('ZELL launch button'),	category = {_('ZELL'), _('Throttle lever'), _('*Essential binds*')}})
	
	-- ZELL Launch Arming
	addInputEntryKey({down = devCmds.Cmd867,	cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('ZELL launch arming switch - ARMED'),	    category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd867,	cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('ZELL launch arming switch - SAFE'),	    category = {_('ZELL')}})
	
	-- ZELL Normal Jettison
	addInputEntryKey({down = devCmds.Cmd861,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL normal jettison - RELEASE'),			category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd861,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL normal jettison - SAFE'),			category = {_('ZELL')}})
	
	-- ZELL Emergency Jettison
	addInputEntryKey({down = devCmds.Cmd859,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL emergency jettison - RELEASE'),		category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd859,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL emergency jettison - SAFE'),			category = {_('ZELL')}})
	
	-- ZELL Normal Jettison Arming
	addInputEntryKey({down = devCmds.Cmd871,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL normal jettison arming - ARMED'),	category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd871,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL normal jettison arming - SAFE'),		category = {_('ZELL')}})
	
	-- ZELL Emergency Jettison Arming
	addInputEntryKey({down = devCmds.Cmd869,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL emergency jettison arming - ARMED'),	category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd869,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL emergency jettison arming - SAFE'),	category = {_('ZELL')}})
	
	-- ZELL Circuit Breaker
	addInputEntryKey({down = devCmds.Cmd865,	cockpit_device_id = devices.MAIN, value_down = 1.0,	name = _('ZELL circuit breaker - OUT'),				category = {_('ZELL')}})
	addInputEntryKey({down = devCmds.Cmd865,	cockpit_device_id = devices.MAIN, value_down = 0.0,	name = _('ZELL circuit breaker - IN'),				category = {_('ZELL')}})

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Cockpit--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Canopy controls

	-- Full open lock release
	addInputEntryKey({down = devCmds.Cmd93, up = devCmds.Cmd93, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Full open lock release'), category = {_('Canopy controls')}})
	
	-- Canopy handle
	addInputEntryKey({down = devCmds.Cmd94, cockpit_device_id = devices.MAIN, value_down = 0.99, name = _('Canopy handle - OPEN/CLOSE'), category = {_('Canopy controls')}},
		{{key = 'C', reformers = {"LCtrl"}}})
	
	-- Internal lock lever
	addInputEntryKey({down = devCmds.Cmd95, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Internal lock lever - Unlocked'), category = {_('Right wall'), _('Canopy controls')}})
	addInputEntryKey({down = devCmds.Cmd95, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Internal lock lever - Locked'), category = {_('Right wall'), _('Canopy controls')}})
	
	--Canopy Open/Close			
	--addInputEntryKey({down = iCommandPlaneFonar,													name = _('Canopy Open/Close'),						category = _('Systems')},
	--	{{key = 'C', reformers = {'LCtrl'}}})

	-- Canopy jettison handle
	addInputEntryKey({down = devCmds.Cmd70, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Canopy jettison handle - Pull'), category = {_('Instrument panel'), _('Canopy controls')}})
	addInputEntryKey({down = devCmds.Cmd70, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Canopy jettison handle - Push'), category = {_('Instrument panel'), _('Canopy controls')}})

--Mirrors

	-- Mirrors Unfold
	addInputEntryKey({down = devCmds.Cmd100, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mirrors - Fold'), category = {_('Front structure'), _('Mirrors')}},
		{{key = 'M', reformers = {"RCtrl", "RShift"}}})
	addInputEntryKey({down = devCmds.Cmd100, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mirrors - Unfold'), category = {_('Front structure'), _('Mirrors')}},
		{{key = 'M', reformers = {"RCtrl", "RAlt"}}})
	
	-- Toggle Mirrors
	addInputEntryKey({down = devCmds.Cmd169, cockpit_device_id = devices.MAIN, value_down = 1.0, 	name = _('Toggle Mirrors'),							category = {_('Front structure'), _('Mirrors')}, features = {"Mirrors"}},
		{{key = 'M' }})	

-- Sliding glare shield

	-- Left sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd607, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Left sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd607, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Left sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})

	-- Central sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd608, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Central sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd608, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Central sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})

	-- Right sliding glare shield
	addInputEntryKey({pressed = devCmds.Cmd609, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Right sliding glare shield - Fold'),	category = {_('Front structure'), _('Glareshield')}})
	addInputEntryKey({pressed = devCmds.Cmd609, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Right sliding glare shield - Unfold'),	category = {_('Front structure'), _('Glareshield')}})


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Flight Instruments---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Clock
	
	-- Clock winding and time setting knob
	addInputEntryKey({pressed = devCmds.Cmd126, up = devCmds.Cmd126, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Clock winding and time setting knob - Clockwise'), category = {_('Clock')}})
	addInputEntryKey({pressed = devCmds.Cmd126, up = devCmds.Cmd126, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Clock winding and time setting knob - Counterclockwise'), category = {_('Clock')}})
	
	-- Elapsed time control button
	addInputEntryKey({down = devCmds.Cmd129, up = devCmds.Cmd129, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Elapsed time control button'), category = {_('Clock')}},
		{{key = 'W', reformers = {"RAlt"}}})
	
	-- Clock winding/setting lever
	addInputEntryKey({down = devCmds.Cmd128, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Clock winding/setting lever - Setting'), category = {_('Clock')}})
	addInputEntryKey({down = devCmds.Cmd128, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Clock winding/setting lever - Winding'), category = {_('Clock')}})	


-- Altimeter
	
	-- Barometric adjustment knob
	addInputEntryKey({pressed = devCmds.Cmd132, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Barometric adjustment knob - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd132, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Barometric adjustment knob - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})
	
	-- RESET-STBY switch
	addInputEntryKey({down = devCmds.Cmd134, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RESET-STBY switch - STBY'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({down = devCmds.Cmd134, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RESET-STBY switch - RESET'), category = {_('Instrument panel'), _('Air data system')}})	

	-- Radioaltimeter
	addInputEntryKey({pressed = devCmds.Cmd136, up = devCmds.Cmd136, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Radioaltimeter - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd136, up = devCmds.Cmd136, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Radioaltimeter - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})


-- Airspeed and Mach number indicator

	-- 	Airspeed marker knob
	addInputEntryKey({pressed = devCmds.Cmd130, up = devCmds.Cmd130, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Airspeed marker knob - Clockwise'), category = {_('Instrument panel'), _('Air data system')}})
	addInputEntryKey({pressed = devCmds.Cmd130, up = devCmds.Cmd130, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Airspeed marker knob - Counterclockwise'), category = {_('Instrument panel'), _('Air data system')}})
	
-- Standby compass
	
	-- Compass fold forward
	addInputEntryKey({down = devCmds.Cmd18, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Compass fold forward - Fold'), category = {_('Instrument panel'), _('Navigation')}})
	addInputEntryKey({down = devCmds.Cmd18, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Compass fold forward - Unfold'), category = {_('Instrument panel'), _('Navigation')}})

	-- Compass light knob
	addInputEntryKey({pressed = devCmds.Cmd19, cockpit_device_id = devices.MAIN, value_pressed = 1, name = _('Compass light knob increase'), category = {_('Instrument panel'), _('Navigation')}})
	addInputEntryKey({pressed = devCmds.Cmd19, cockpit_device_id = devices.MAIN, value_pressed = -1, name = _('Compass light knob decrease'), category = {_('Instrument panel'), _('Navigation')}})

-- Accelerometer
	
	-- Accelerometer reset button
	addInputEntryKey({down = devCmds.Cmd181, up = devCmds.Cmd181, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Accelerometer reset button'), category = {_('Instrument panel')}})

-- Standby attitude indicator
	
	-- Adjustment knob (Standby attitude indicator pull-to-erect and pitch trim correction knob)
	addInputEntryKey({down = devCmds.Cmd155, up = devCmds.Cmd155, cockpit_device_id = devices.MAIN, value_down = 1.0, value_up = 0.0, name = _('Standby attitude indicator pull-to-erect'), category = {_('Instrument panel')}})
	addInputEntryKey({pressed = devCmds.Cmd157, cockpit_device_id  = devices.MAIN, value_pressed = 0.25, name = _('Standby attitude indicator pitch trim correction knob - Clockwise'), category = {_('Instrument panel')}})
	addInputEntryKey({pressed = devCmds.Cmd157, cockpit_device_id  = devices.MAIN, value_pressed = -0.25, name = _('Standby attitude indicator pitch trim correction knob - Counterclockwise'), category = {_('Instrument panel')}})

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Engine Controls------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Engine start switches
	
	-- Start switch 1
	addInputEntryKey({down = devCmds.Cmd39, up = devCmds.Cmd39, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Start switch 1 - START'), category = {_('Left forward panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd40, up = devCmds.Cmd40, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Start switch 1 - STOP'), category = {_('Left forward panel'), _('Engine')}})
	
	-- Start switch 2
	addInputEntryKey({down = devCmds.Cmd41, up = devCmds.Cmd41, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Start switch 2 - START'), category = {_('Left forward panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd42, up = devCmds.Cmd42, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Start switch 2 - STOP'), category = {_('Left forward panel'), _('Engine')}})

	-- Engine motoring
	addInputEntryKey({down = devCmds.Cmd38, up = devCmds.Cmd38, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engine motoring'), category = {_('Right console'), _('Engine')}})

-- Emergency nozzle closure handle
	addInputEntryKey({down = devCmds.Cmd53, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Emergency nozzle closure handle - OUT'), category = {_('Instrument panel'), _('Engine')}})
	addInputEntryKey({down = devCmds.Cmd53, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Emergency nozzle closure handle - IN'), category = {_('Instrument panel'), _('Engine')}})	
	

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Electrical System---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Generator switches
	
	-- Generator no.1 switch guard
	addInputEntryKey({down = devCmds.Cmd71, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Generator no.1 switch guard - OPEN'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd71, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Generator no.1 switch guard - CLOSE'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.1 switch
	addInputEntryKey({down = devCmds.Cmd73, up = devCmds.Cmd73, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Generator no.1 switch - ON-RESET'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd74, up = devCmds.Cmd74, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Generator no.1 switch - OFF'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.2 switch guard
	addInputEntryKey({down = devCmds.Cmd75, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Generator no.2 switch guard - OPEN'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd75, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Generator no.2 switch guard - CLOSE'), category = {_('Right forward panel'), _('Electrical system')}})
	
	-- Generator no.2 switch
	addInputEntryKey({down = devCmds.Cmd77, up = devCmds.Cmd77, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Generator no.2 switch - ON-RESET'), category = {_('Right forward panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd78, up = devCmds.Cmd78, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Generator no.2 switch - OFF'), category = {_('Right forward panel'), _('Electrical system')}})

-- Hydraulic generator reset button
	addInputEntryKey({down = devCmds.Cmd163, up = devCmds.Cmd163, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Hydraulic generator reset button'), category = {_('Right forward panel'), _('Hydraulic system')}})

-- Ram air turbine extension handle
	addInputEntryKey({down = devCmds.Cmd29, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ram air turbine extension handle - OUT'), category = {_('Instrument panel'), _('Electrical system')}})
	addInputEntryKey({down = devCmds.Cmd29, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ram air turbine extension handle - IN'), category = {_('Instrument panel'), _('Electrical system')}})	


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Fuel System---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Fuel control panel
	
	-- External tank fuel selector switch
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External tank fuel selector switch - TIP'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External tank fuel selector switch - OFF'), category = {_('Left console'), _('Fuel system')}})	
	addInputEntryKey({down = devCmds.Cmd51, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('External tank fuel selector switch - PYLON'), category = {_('Left console'), _('Fuel system')}})
	
	-- Fuel shut-off switch guard
	addInputEntryKey({down = devCmds.Cmd45, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Fuel shut-off switch guard - OPEN'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd45, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Fuel shut-off switch guard - CLOSE'), category = {_('Left console'), _('Fuel system')}})

	-- Fuel shut-off switch
	addInputEntryKey({down = devCmds.Cmd48, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Fuel shut-off switch - ON'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd48, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Fuel shut-off switch - OFF'), category = {_('Left console'), _('Fuel system')}})
	
	-- Selected tank empty light
	addInputEntryKey({down = devCmds.Cmd407, up = devCmds.Cmd407, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Selected tank empty light - PUSH'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({pressed = devCmds.Cmd408, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Selected tank empty light - Increase'), category = {_('Left console'), _('Fuel system')}})
	addInputEntryKey({pressed = devCmds.Cmd408, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Selected tank empty light - Decrease'), category = {_('Left console'), _('Fuel system')}})

	-- Fuel quantity and warning lights test switch
	addInputEntryKey({down = devCmds.Cmd57, up = devCmds.Cmd57, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Fuel quantity and warning lights test switch - FUEL QUANTITY'), category = {_('Right forward panel'), _('Fuel system'), _('Warning Lights')}})
	addInputEntryKey({down = devCmds.Cmd58, up = devCmds.Cmd58, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Fuel quantity and warning lights test switch - WARNING LIGHTS TEST'), category = {_('Right forward panel'), _('Fuel system'), _('Warning Lights')}})

-- External fuel quantity indicator selector switch
	addInputEntryKey({down = devCmds.Cmd30, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External fuel quantity indicator selector switch - TIP'), category = {_('Instrument panel'), _('Fuel system')}})
	addInputEntryKey({down = devCmds.Cmd30, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External fuel quantity indicator selector switch - PYLON'), category = {_('Instrument panel'), _('Fuel system')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Stability and Autoflight---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Autopilot control panel
	
	-- Turn switch
	addInputEntryKey({down = devCmds.Cmd215, up = devCmds.Cmd215, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Turn switch - RIGHT'), category = {_('Left console'), _('Autopilot')}})
	addInputEntryKey({down = devCmds.Cmd214, up = devCmds.Cmd214, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Turn switch - LEFT'), category = {_('Left console'), _('Autopilot')}})
	
	-- Heading switch
	addInputEntryKey({down = devCmds.Cmd217, up = devCmds.Cmd217, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Heading switch - NAV'), category = {_('Left console'), _('Autopilot')}})
	addInputEntryKey({down = devCmds.Cmd216, up = devCmds.Cmd216, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Heading switch - Left'), category = {_('Left console'), _('Autopilot')}})
	
	-- Engage switch
	addInputEntryKey({down = devCmds.Cmd218, up = devCmds.Cmd218, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engage switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware
	
	-- Altitude hold switch
	addInputEntryKey({down = devCmds.Cmd219, up = devCmds.Cmd219, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Altitude hold switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware

	-- Mach hold switch
	addInputEntryKey({down = devCmds.Cmd220, up = devCmds.Cmd220, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mach hold switch'), category = {_('Left console'), _('Autopilot')}}) -- Probably would be nice to have ON and OFF binds to accomodate varying hardware


-- Stability control switches
	
	-- Roll damper switch guard
	addInputEntryKey({down = devCmds.Cmd202, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Roll damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd202, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Roll damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Roll damper switch
	addInputEntryKey({down = devCmds.Cmd203, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Roll damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd203, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Roll damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	
	-- Pitch damper switch guard
	addInputEntryKey({down = devCmds.Cmd200, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Pitch damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd200, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Pitch damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Pitch damper switch
	addInputEntryKey({down = devCmds.Cmd201, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitch damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd201, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitch damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	-- Yaw damper switch guard
	addInputEntryKey({down = devCmds.Cmd204, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Yaw damper switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd204, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Yaw damper switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})
	
	-- Yaw damper switch
	addInputEntryKey({down = devCmds.Cmd205, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Yaw damper switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd205, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Yaw damper switch - OFF'), category = {_('Left console'), _('Flight Control')}})
	
	-- Automatic pitch control cutout switch guard
	addInputEntryKey({down = devCmds.Cmd206, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Automatic pitch control cutout switch guard - OPEN'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd206, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Automatic pitch control cutout switch guard - CLOSE'), category = {_('Left console'), _('Flight Control')}})

	-- Automatic pitch control cutout switch
	addInputEntryKey({down = devCmds.Cmd207, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Automatic pitch control cutout switch - ON'), category = {_('Left console'), _('Flight Control')}})
	addInputEntryKey({down = devCmds.Cmd207, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Automatic pitch control cutout switch - OFF'), category = {_('Left console'), _('Flight Control')}})

	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Radar Controls-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Radar control panel
	
	-- TT-ST switch
	addInputEntryKey({down = devCmds.Cmd415, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('TT-ST switch - TT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd415, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('TT-ST switch - ST'), category = {_('Left console'), _('Radar')}})
	
	-- Altitude set and range gate knob
	addInputEntryKey({pressed = devCmds.Cmd921, cockpit_device_id  = devices.RADAR, value_pressed = 0.1, name = _('Altitude set and range gate knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd921, cockpit_device_id  = devices.RADAR, value_pressed = -0.1, name = _('Altitude set and range gate knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd920, name = _('Altitude set and range gate knob - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- Radar mode selector
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('Radar mode selector - OFF'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.1, name = _('Radar mode selector - SBY'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.2, name = _('Radar mode selector - GCG'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.3, name = _('Radar mode selector - AA'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.4, name = _('Radar mode selector - GMP'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.5, name = _('Radar mode selector - GMS'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 0.6, name = _('Radar mode selector - AG'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('Radar mode selector - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd417, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('Radar mode selector - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	
	-- CENT CONTR switch
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('CENT CONTR switch - RIGHT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('CENT CONTR switch - CENT'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd418, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('CENT CONTR switch - LEFT'), category = {_('Left console'), _('Radar')}})
	
	-- Antenna tilt thumbwheel
	addInputEntryKey({pressed = devCmds.Cmd923, cockpit_device_id = devices.RADAR, value_pressed = 0.2, name = _('Antenna tilt thumbwheel - Up'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd923, cockpit_device_id = devices.RADAR, value_pressed = -0.2, name = _('Antenna tilt thumbwheel - Down'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd922, name = _('Antenna tilt thumbwheel - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- IF gain thumbwheel
	addInputEntryKey({pressed = devCmds.Cmd925, cockpit_device_id = devices.RADAR, value_pressed = 0.2, name = _('IF gain thumbwheel - Decrease'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd925, cockpit_device_id = devices.RADAR, value_pressed = -0.2, name = _('IF gain thumbwheel - Increase'), category = {_('Left console'), _('Radar')}})
	addInputEntryAxis({action = devCmds.Cmd924, name = _('IF gain thumbwheel - Axis'), category = {_('Left console'), _('Radar')}})
	
	-- Range switch
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = 1.0, name = _('Range switch - 10-1000'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = 0.0, name = _('Range switch - 20-1500'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd421, cockpit_device_id = devices.RADAR, value_down = -1.0, name = _('Range switch - 40-2000'), category = {_('Left console'), _('Radar')}})
	
	-- RANGE CURSOR knob
	addInputEntryKey({pressed = devCmds.Cmd422, cockpit_device_id  = devices.RADAR, value_pressed = 1.0, name = _('RANGE CURSOR knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd422, cockpit_device_id  = devices.RADAR, value_pressed = -1.0, name = _('RANGE CURSOR knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})
	
	-- OFFSET CURSOR knob
	addInputEntryKey({pressed = devCmds.Cmd423, cockpit_device_id  = devices.RADAR, value_pressed = 1.0, name = _('OFFSET CURSOR knob - Clockwise'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd423, cockpit_device_id  = devices.RADAR, value_pressed = -1.0, name = _('OFFSET CURSOR knob - Counterclockwise'), category = {_('Left console'), _('Radar')}})

		-- Narrow scan switch
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Narrow scan switch - Forward'), category = {_('Left console'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Narrow scan switch - Aft'), category = {_('Left console'), _('Radar')}})

	-- Transmitter reset button
	addInputEntryKey({down = devCmds.Cmd335, up = devCmds.Cmd335, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Transmitter reset button'), category = {_('Front structure'), _('Systems')}})


	-- Radar lock-on light
	addInputEntryKey({down = devCmds.Cmd22, up = devCmds.Cmd22, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Radar lock-on light - PUSH'), category = {_('Front structure'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd23, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radar lock-on light - Increase'), category = {_('Front structure'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd23, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radar lock-on light - Decrease'), category = {_('Front structure'), _('Radar')}})
	
-- Radar indicator and control panel
	
	-- Erase intensity dial
	addInputEntryKey({pressed = devCmds.Cmd60, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Erase intensity dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd60, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Erase intensity dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Cursor dial
	addInputEntryKey({pressed = devCmds.Cmd61, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cursor dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd61, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cursor dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Transmitter tune switch
	addInputEntryKey({down = devCmds.Cmd62, up = devCmds.Cmd62, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Transmitter tune switch - INCR'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd63, up = devCmds.Cmd63, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Transmitter tune switch - DECR'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Light dim dial
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Light dim dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Light dim dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Horizon line center dial
	addInputEntryKey({pressed = devCmds.Cmd65, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Horizon line center dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd65, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Horizon line center dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Clutter elimination switch
	addInputEntryKey({down = devCmds.Cmd66, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Clutter elimination switch - ON'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({down = devCmds.Cmd66, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Clutter elimination switch - OFF'), category = {_('Instrument panel'), _('Radar')}})
	
	-- Memory dial
	addInputEntryKey({pressed = devCmds.Cmd67, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Memory dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd67, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Memory dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})

	-- Video pedestal dial
	addInputEntryKey({pressed = devCmds.Cmd68, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Video pedestal dial - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd68, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Video pedestal dial - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	-- RED knob
	addInputEntryKey({pressed = devCmds.Cmd69, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('RED knob - Clockwise'), category = {_('Instrument panel'), _('Radar')}})
	addInputEntryKey({pressed = devCmds.Cmd69, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('RED knob - Counterclockwise'), category = {_('Instrument panel'), _('Radar')}})
	
	
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--UHF Radio-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--UHF Radio
	
	-- UHF preset channel selector
	addInputEntryKey({down = devCmds.Cmd405, cockpit_device_id = devices.MAIN, value_down = -0.03, name = _('UHF preset channel selector - Clockwise'), category = {_('Instrument panel'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd405, cockpit_device_id = devices.MAIN, value_down = 0.03, name = _('UHF preset channel selector - Counterclockwise'), category = {_('Instrument panel'), _('UHF Radio')}})
	
	-- Voice emer guard
	addInputEntryKey({down = devCmds.Cmd233, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Voice emer guard - OPEN'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd233, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Voice emer guard - CLOSE'), category = {_('Left console'), _('UHF Radio')}})

	-- Voice emer switch
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Voice emer switch - Forward'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd232, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Voice emer switch - Aft'), category = {_('Left console'), _('UHF Radio')}})


-- UHF command radio control panel
	
	-- Manual frequency selector knob (hundreds MHz)
	addInputEntryKey({down = devCmds.Cmd455, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (hundreds MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd455, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (hundreds MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (tens MHz)
	addInputEntryKey({down = devCmds.Cmd885, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (tens MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd885, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (tens MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (units MHz)
	addInputEntryKey({down = devCmds.Cmd886, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (units MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd886, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (units MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Manual frequency selector knob (tenths MHz)
	addInputEntryKey({down = devCmds.Cmd887, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF Radio manual frequency selector knob (tenths MHz) - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd887, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('UHF Radio manual frequency selector knob (tenths MHz) - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})

	-- Tone button
	addInputEntryKey({down = devCmds.Cmd459, up = devCmds.Cmd459, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Tone button'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Mode switch
	addInputEntryKey({down = devCmds.Cmd460, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mode switch - MAN'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd460, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mode switch - PRE'), category = {_('Left console'), _('UHF Radio')}})
	
	-- UHF Radio volume control knob
	addInputEntryKey({pressed = devCmds.Cmd891, cockpit_device_id  = devices.MAIN, value_pressed = 0.1, name = _('UHF Radio volume control knob - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({pressed = devCmds.Cmd891, cockpit_device_id  = devices.MAIN, value_pressed = -0.1, name = _('UHF Radio volume control knob - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryAxis({action = devCmds.Cmd890, name = _('UHF Radio volume control knob - Axis'), category = {_('Left console'), _('UHF Radio')}})
	
	-- Function switch
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Function switch - OFF'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Function switch - T/R'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Function switch - T/R + G'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd462, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Function switch - ADF'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd889, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Function switch - Clockwise'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd889, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Function switch - Counterclockwise'), category = {_('Left console'), _('UHF Radio')}})

-- UHF antenna select switch
	addInputEntryKey({down = devCmds.Cmd230, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UHF antenna select switch - TOP'), category = {_('Left console'), _('UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd230, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('UHF antenna select switch - BOTTOM'), category = {_('Left console'), _('UHF Radio')}})

-- Emergency UHF control panel
	
	-- RCV-RCV/XMT switch guard
	addInputEntryKey({down = devCmds.Cmd463, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('RCV-RCV/XMT switch guard - OPEN'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd463, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('RCV-RCV/XMT switch guard - CLOSE'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- RCV-RCV/XMT switch
	addInputEntryKey({down = devCmds.Cmd464, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RCV-RCV/XMT switch - RCV'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd464, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RCV-RCV/XMT switch - RCV/XMT'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- Emergency UHF Radio volume control knob
	addInputEntryKey({pressed = devCmds.Cmd898, cockpit_device_id  = devices.MAIN, value_pressed = -0.1, name = _('Emergency UHF Radio volume control knob - Clockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({pressed = devCmds.Cmd898, cockpit_device_id  = devices.MAIN, value_pressed = 0.1, name = _('Emergency UHF Radio volume control knob - Counterclockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryAxis({action = devCmds.Cmd466, name = _('Emergency UHF Radio volume control knob - Axis'), category = {_('Left console'), _('Emergency UHF Radio')}})
	
	-- Channel select switch
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Channel select switch - OFF'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Channel select switch - 1'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Channel select switch - 2'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd467, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Channel select switch - GUARD'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd897, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel select switch - Clockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})
	addInputEntryKey({down = devCmds.Cmd897, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel select switch - Counterclockwise'), category = {_('Left console'), _('Emergency UHF Radio')}})

	
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Warning Lights-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Fire warning light
	
	-- Left fire warning light
	addInputEntryKey({down = devCmds.Cmd20, up = devCmds.Cmd20, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Left fire warning light'), category = {_('Instrument panel'), _('Warning Lights')}})
	
	-- Right fire warning light
	addInputEntryKey({down = devCmds.Cmd21, up = devCmds.Cmd21, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Right fire warning light'), category = {_('Instrument panel'), _('Warning Lights')}})

-- Compressor inlet temperature warning light
	addInputEntryKey({down = devCmds.Cmd28, up = devCmds.Cmd28, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Compressor inlet temperature warning light'), category = {_('Instrument panel'), _('Warning Lights')}})


-- Engine oil level low warning light
	addInputEntryKey({down = devCmds.Cmd159, up = devCmds.Cmd159, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Engine oil level low warning light - PUSH'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd160, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Engine oil level low warning light - Increase'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})
	addInputEntryKey({pressed = devCmds.Cmd160, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Engine oil level low warning light - Decrease'), category = {_('Right forward panel'), _('Engine'), _('Warning Lights')}})

-- Oil warn test button
	addInputEntryKey({down = devCmds.Cmd162, up = devCmds.Cmd162, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Oil warn test button'), category = {_('Right forward panel'), _('Engine')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Weapons Control System-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Armament control panel
	
	-- Optical boresight test switch
	addInputEntryKey({down = devCmds.Cmd379, up = devCmds.Cmd379, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Optical boresight test switch'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Bomb arming switch
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb arming switch - NOSE & TAIL'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb arming switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd380, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Bomb arming switch - TAIL ONLY'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Bomb release switch
	addInputEntryKey({down = devCmds.Cmd381, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb release switch - AUTO RELEASE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd381, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb release switch - MANUAL RELEASE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Armament mode selector switch
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Armament mode selector switch - ROCKET'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Armament mode selector switch - GUN'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd382, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Armament mode selector switch - MISSILE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 1
	addInputEntryKey({down = devCmds.Cmd383, up = devCmds.Cmd383, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Tip'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 2
	addInputEntryKey({down = devCmds.Cmd384, up = devCmds.Cmd384, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Wing'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 3
	addInputEntryKey({down = devCmds.Cmd385, up = devCmds.Cmd385, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Left Fuselage'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 4
	addInputEntryKey({down = devCmds.Cmd386, up = devCmds.Cmd386, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Fuselage'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 5
	addInputEntryKey({down = devCmds.Cmd387, up = devCmds.Cmd387, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Wing'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- External stores selector button 6
	addInputEntryKey({down = devCmds.Cmd388, up = devCmds.Cmd388, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores selector button Right Tip'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Mechanical cage knob
	addInputEntryKey({down = devCmds.Cmd389, up = devCmds.Cmd389, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mechanical cage knob'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Manual reticle depression control knob
	addInputEntryKey({pressed = devCmds.Cmd390, up = devCmds.Cmd390, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Manual reticle depression control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd390, up = devCmds.Cmd390, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Manual reticle depression control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Optical sight switch
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Optical sight switch - NORM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Optical sight switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})	
	addInputEntryKey({down = devCmds.Cmd392, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Optical sight switch - MANUAL'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Ammunition rounds counter reset switch
	addInputEntryKey({down = devCmds.Cmd394, up = devCmds.Cmd394, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Ammunition rounds counter reset switch - FAST'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd393, up = devCmds.Cmd393, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Ammunition rounds counter reset switch - SLOW'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Missile signal volume control knob
	addInputEntryKey({pressed = devCmds.Cmd395, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Missile signal volume control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd395, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Missile signal volume control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Forward firing master arming switch guard
	addInputEntryKey({down = devCmds.Cmd396, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Forward firing master arming switch guard - OPEN'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd396, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Forward firing master arming switch guard - CLOSE'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Forward firing master arming switch
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Forward firing master arming switch - ARMT & CAM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Forward firing master arming switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd401, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Forward firing master arming switch - CAM'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Infrared sight switch
	addInputEntryKey({down = devCmds.Cmd398, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Infrared sight switch - ON'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd398, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Infrared sight switch - OFF'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Infrared brightness control knob
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Infrared brightness control knob - 1'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Infrared brightness control knob - 2'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Infrared brightness control knob - 3'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Infrared brightness control knob - 4'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Infrared brightness control knob - 5'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Infrared brightness control knob - 6'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.6, name = _('Infrared brightness control knob - 7'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 0.7, name = _('Infrared brightness control knob - 8'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Infrared brightness control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({down = devCmds.Cmd399, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Infrared brightness control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

	-- Optical sight reticle light control knob
	addInputEntryKey({pressed = devCmds.Cmd400, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Optical sight reticle light control knob - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd400, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Optical sight reticle light control knob - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Armament control panel')}})

-- Rocket select switch
	addInputEntryKey({down = devCmds.Cmd231, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rocket select switch - AUTO'), category = {_('Left console'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd231, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rocket select switch - MANUAL'), category = {_('Left console'), _('Weapons system')}})

-- Stores jettison

	-- External stores jettison button
	addInputEntryKey({down = devCmds.Cmd334, up = devCmds.Cmd334, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('External stores jettison button'), category = {_('Left forward panel'), _('Fuel system'), _('Weapons system')}})
	
	-- Pylon jettison guard
	addInputEntryKey({down = devCmds.Cmd314, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Pylon jettison guard - OPEN'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd314, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Pylon jettison guard - CLOSE'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})
	
	-- Pylon jettison switch
	addInputEntryKey({down = devCmds.Cmd311, up = devCmds.Cmd311, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Pylon jettison switch'), category = {_('Right console'), _('Fuel system'), _('Weapons system')}})

-- Optical sight servoamplifier test button
	addInputEntryKey({down = devCmds.Cmd591, up = devCmds.Cmd591, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Optical sight servoamplifier test button'), category = {_('Right console'), _('Weapons system')}})
	
-- Dual Timer Control Panel
	
	-- TIMER RUN-IN knob
	addInputEntryKey({down = devCmds.Cmd540, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('TIMER RUN-IN knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd540, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('TIMER RUN-IN knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	
	-- TIMER RELEASE knob
	addInputEntryKey({down = devCmds.Cmd542, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('TIMER RELEASE knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd542, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('TIMER RELEASE knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	
	-- Power-On light
	addInputEntryKey({down = devCmds.Cmd544, up = devCmds.Cmd544, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Power-On light - PUSH'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd545, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Power-On light - Increase'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd545, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Power-On light - Decrease'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

	-- Extra RUN-IN TIMER knob
	addInputEntryKey({down = devCmds.Cmd603, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Extra RUN-IN TIMER knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd603, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Extra RUN-IN TIMER knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

	
	-- Extra timer switch
	addInputEntryKey({down = devCmds.Cmd333, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Extra timer switch - ON'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})
	addInputEntryKey({down = devCmds.Cmd333, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Extra timer switch - OFF'), category = {_('Right console'), _('Weapons system'), _('Dual timer bombing control panel')}})

-- Special weapons selector panel
	
	-- Drop lock switch guard
	addInputEntryKey({down = devCmds.Cmd370, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Drop lock switch guard - OPEN'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd370, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Drop lock switch guard - CLOSE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Drop lock switch
	addInputEntryKey({down = devCmds.Cmd373, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Drop lock switch - READY'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd373, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Drop lock switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- External stores rotary selector switch
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External stores rotary selector switch - SPL STORES'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('External stores rotary selector switch - SAFE'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('External stores rotary selector switch - BOMBS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('External stores rotary selector switch - TANKS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('External stores rotary selector switch - TIP STORES'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd376, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('External stores rotary selector switch - UAR'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd901, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External stores rotary selector switch - Clockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd901, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('External stores rotary selector switch - Counterclockwise'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Bomb toss selector switch
	addInputEntryKey({down = devCmds.Cmd377, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb toss selector switch - HI TOSS'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	addInputEntryKey({down = devCmds.Cmd377, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb toss selector switch - LOW TOSS FUZING'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})
	
	-- Special weapons emergency jettison button
	addInputEntryKey({down = devCmds.Cmd378, up = devCmds.Cmd378, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Special weapons emergency jettison button'), category = {_('Instrument panel'), _('Weapons system'), _('Special weapons selector panel')}})


-- Special store monitor panel
	
	-- Selector switch
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Selector switch - OFF'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Selector switch - SAFE'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Selector switch - GND'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Selector switch - AIR'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Selector switch - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd525, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Selector switch - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- Warning light
	addInputEntryKey({down = devCmds.Cmd526, up = devCmds.Cmd526, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Warning light - PUSH'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd527, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Warning light - Increase'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd527, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Warning light - Decrease'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- DIM control knob
	addInputEntryKey({pressed = devCmds.Cmd529, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('DIM control knob - Clockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({pressed = devCmds.Cmd529, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('DIM control knob - Counterclockwise'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- LAMP TEST SWITCH button
	addInputEntryKey({down = devCmds.Cmd531, up = devCmds.Cmd531, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('LAMP TEST SWITCH button'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	
	-- Selector switch lock
	addInputEntryKey({down = devCmds.Cmd532, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Selector switch lock - SGA'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})
	addInputEntryKey({down = devCmds.Cmd532, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Selector switch lock - OS'), category = {_('Right console'), _('Weapons system'), _('Special store monitor panel')}})

-- Gun firing override ground test switch
	addInputEntryKey({down = devCmds.Cmd470, up = devCmds.Cmd470, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Gun firing override ground test switch - EXTERNAL PURGE'), category = {_('Left console'), _('Weapons system')}})
	addInputEntryKey({down = devCmds.Cmd469, up = devCmds.Cmd469, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Gun firing override ground test switch - NORMAL PURGE'), category = {_('Left console'), _('Weapons system')}})
	

-- Bomb release light
	addInputEntryKey({down = devCmds.Cmd25, up = devCmds.Cmd25, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Bomb release light - PUSH'), category = {_('Front structure'), _('Weapons system')}})
	addInputEntryKey({pressed = devCmds.Cmd26, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Bomb release light - Increase'), category = {_('Front structure'), _('Weapons system')}})
	addInputEntryKey({pressed = devCmds.Cmd26, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Bomb release light - Decrease'), category = {_('Front structure'), _('Weapons system')}})
	


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--IFF System------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- IFF control panel

	-- REPLY light
	addInputEntryKey({down = devCmds.Cmd485, up = devCmds.Cmd485, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('REPLY light - PUSH'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd486, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('REPLY light - Increase'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd486, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('REPLY light - Decrease'), category = {_('Right console'), _('IFF')}})
	
	-- TEST light
	addInputEntryKey({down = devCmds.Cmd488, up = devCmds.Cmd488, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('TEST light - PUSH'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd489, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('TEST light - Increase'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({pressed = devCmds.Cmd489, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('TEST light - Decrease'), category = {_('Right console'), _('IFF')}})
	
	-- IFF mode selector
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('IFF mode selector - HOLD'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('IFF mode selector - A'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('IFF mode selector - B'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('IFF mode selector - ZERO'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('IFF mode selector - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd491, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('IFF mode selector - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- ON-OUT switch
	addInputEntryKey({down = devCmds.Cmd492, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('ON-OUT switch - ON'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd492, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('ON-OUT switch - OUT'), category = {_('Right console'), _('IFF')}})
	
	-- Audio light switch
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Audio light switch - AUDIO'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Audio light switch - OUT'), category = {_('Right console'), _('IFF')}})	
	addInputEntryKey({down = devCmds.Cmd493, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Audio light switch - LIGHT'), category = {_('Right console'), _('IFF')}})
	
	-- M1 mode switch
	addInputEntryKey({down = devCmds.Cmd494, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M1 mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd494, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M1 mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd495, up = devCmds.Cmd495, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M1 mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- M2 mode switch
	addInputEntryKey({down = devCmds.Cmd496, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M2 mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd496, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M2 mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd497, up = devCmds.Cmd497, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M2 mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- M3/A mode switch
	addInputEntryKey({down = devCmds.Cmd498, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('M3/A mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd498, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('M3/A mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd499, up = devCmds.Cmd499, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('M3/A mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- MC mode switch
	addInputEntryKey({down = devCmds.Cmd500, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('MC mode switch - M1'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd500, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('MC mode switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd501, up = devCmds.Cmd501, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('MC mode switch - TEST'), category = {_('Right console'), _('IFF')}})
	
	-- 1/P-OUT-MIC switch
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('1/P-OUT-MIC switch - MIC'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('1/P-OUT-MIC switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd503, up = devCmds.Cmd503, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('1/P-OUT-MIC switch - 1/P'), category = {_('Right console'), _('IFF')}})
	
	-- MASTER selector switch
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('MASTER selector switch - OFF'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('MASTER selector switch - STBY'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('MASTER selector switch - LOW'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('MASTER selector switch - NORM'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('MASTER selector switch - EMER'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('MASTER selector switch - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd504, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('MASTER selector switch - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- RAD TEST switch
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('RAD TEST switch - RAD'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd502, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('RAD TEST switch - OUT'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd503, up = devCmds.Cmd503, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('RAD TEST switch - RAD TEST'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector left outer knob
	addInputEntryKey({down = devCmds.Cmd507, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector left outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd507, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector left outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector left inner knob
	addInputEntryKey({down = devCmds.Cmd509, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector left inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd509, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector left inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector center outer knob
	addInputEntryKey({down = devCmds.Cmd511, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector center outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd511, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector center outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector center inner knob
	addInputEntryKey({down = devCmds.Cmd513, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector center inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd513, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector center inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector right outer knob
	addInputEntryKey({down = devCmds.Cmd515, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector right outer knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd515, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector right outer knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})
	
	-- Code selector right inner knob
	addInputEntryKey({down = devCmds.Cmd517, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Code selector right inner knob - Clockwise'), category = {_('Right console'), _('IFF')}})
	addInputEntryKey({down = devCmds.Cmd517, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Code selector right inner knob - Counterclockwise'), category = {_('Right console'), _('IFF')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Navigation System-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Position and homing indicator (PHI)
	
	-- Mode selector
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('PHI mode selector - DR SET'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('PHI mode selector - DR'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('PHI mode selector - IN'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('PHI mode selector - IN SET'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('PHI mode selector - TCN'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('PHI mode selector - TCN APP'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('PHI mode selector - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({down = devCmds.Cmd150, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('PHI mode selector - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Grivation set knob
	addInputEntryKey({pressed = devCmds.Cmd932, up = devCmds.Cmd932, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Grivation set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd932, up = devCmds.Cmd932, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Grivation set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Distance set knob
	addInputEntryKey({pressed = devCmds.Cmd934, up = devCmds.Cmd934, cockpit_device_id  = devices.MAIN, value_pressed = 0.015, value_up = 0.0, name = _('Distance set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd934, up = devCmds.Cmd934, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Distance set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	
	-- Bearing set knob
	addInputEntryKey({pressed = devCmds.Cmd936, up = devCmds.Cmd936, cockpit_device_id  = devices.MAIN, value_pressed = 0.015, value_up = 0.0, name = _('Bearing set knob - Clockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})
	addInputEntryKey({pressed = devCmds.Cmd936, up = devCmds.Cmd936, cockpit_device_id  = devices.MAIN, value_pressed = -0.015, value_up = 0.0, name = _('Bearing set knob - Counterclockwise'), category = {_('Instrument panel'), _('Navigation'), _('Position and homing indicator (PHI)')}})

-- PHI navigation control panel
	
	-- Station selector dial
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Station selector dial - 1'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.05, name = _('Station selector dial - 2'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Station selector dial - 3'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.15, name = _('Station selector dial - 4'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Station selector dial - 5'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.25, name = _('Station selector dial - 6'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Station selector dial - 7'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.35, name = _('Station selector dial - 8'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Station selector dial - 9'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.45, name = _('Station selector dial - 10'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Station selector dial - 11'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 0.55, name = _('Station selector dial - 12'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Station selector dial - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({down = devCmds.Cmd552, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Station selector dial - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Station selector unit release button
	addInputEntryKey({down = devCmds.Cmd554, up = devCmds.Cmd554, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Station selector unit release button'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Mode sequence indicator light
	addInputEntryKey({down = devCmds.Cmd555, up = devCmds.Cmd555, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Mode sequence indicator light - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd556, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Mode sequence indicator light - Increase'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd556, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Mode sequence indicator light - Decrease'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Wind speed set knob
	addInputEntryKey({down = devCmds.Cmd558, up = devCmds.Cmd558, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Wind speed set knob - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd559, up = devCmds.Cmd559, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Wind speed set knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd559, up = devCmds.Cmd559, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Wind speed set knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	
	-- Wind direction set knob
	addInputEntryKey({down = devCmds.Cmd561, up = devCmds.Cmd561, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Wind direction set knob - PUSH'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd562, up = devCmds.Cmd562, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Wind direction set knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd562, up = devCmds.Cmd562, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Wind direction set knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('PHI navigation control panel')}})

--Inertial navigator control panel

	-- MODE light
	addInputEntryKey({down = devCmds.Cmd567, up = devCmds.Cmd567, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('MODE light - PUSH'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd568, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('MODE light - Increase'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd568, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('MODE light - Decrease'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- HEAT light
	addInputEntryKey({down = devCmds.Cmd570, up = devCmds.Cmd570, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('HEAT light'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- Mode selector switch
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Mode selector switch - OFF'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Mode selector switch - STBY'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Mode selector switch - ALIGN'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Mode selector switch - NAV'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Mode selector switch - COMP ONLY'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Mode selector switch - Clockwise'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})
	addInputEntryKey({down = devCmds.Cmd350, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Mode selector switch - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('Inertial navigator control panel')}})

	-- Invert align switch
	addInputEntryKey({down = devCmds.Cmd606, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Invert align switch - BRIGHT'), category = {_('Right wall'), _('Systems')}}) --Not sure what the function of this switch is
	addInputEntryKey({down = devCmds.Cmd606, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Invert align switch - DIM'), category = {_('Right wall'), _('Systems')}})

-- C-2G compass control panel
	
	-- DG-MAG switch
	addInputEntryKey({down = devCmds.Cmd564, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('DG-MAG switch - DG'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	addInputEntryKey({down = devCmds.Cmd564, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('DG-MAG switch - MAG'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	
	-- Synchronizing knob
	addInputEntryKey({pressed = devCmds.Cmd565, up = devCmds.Cmd565, cockpit_device_id  = devices.MAIN, value_pressed = 0.5, value_up = 0.0, name = _('Synchronizing knob - Clockwise'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd565, up = devCmds.Cmd565, cockpit_device_id  = devices.MAIN, value_pressed = -0.5, value_up = 0.0, name = _('Synchronizing knob - Counterclockwise'), category = {_('Right console'), _('Navigation'), _('C-2G compass control panel')}})

-- Ground speed selector
	
	-- Ground speed selector knob
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ground speed selector knob - OFF'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Ground speed selector knob - 390'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Ground speed selector knob - 450'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Ground speed selector knob - 510'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Ground speed selector knob - 529'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.5, name = _('Ground speed selector knob - 562'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.6, name = _('Ground speed selector knob - 596'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 0.7, name = _('Ground speed selector knob - T'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ground speed selector knob - Clockwise'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd550, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Ground speed selector knob - Counterclockwise'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	
	-- Ground speed selector switch
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ground speed selector switch - TAS'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ground speed selector switch - OFF'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})	
	addInputEntryKey({down = devCmds.Cmd551, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Ground speed selector switch - VG'), category = {_('Right wall'), _('Navigation'), _('Ground speed selector')}})

--TACAN control panel
	
	-- Function selector switch
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Function selector switch - OFF'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.1, name = _('Function selector switch - SBY'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.2, name = _('Function selector switch - REC'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.3, name = _('Function selector switch - T/R SHORT'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd480, cockpit_device_id = devices.MAIN, value_down = 0.4, name = _('Function selector switch - T/R NORM'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd911, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Function selector switch - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd911, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Function selector switch - Counterclockwise'), category = {_('Right console'), _('TACAN')}})

	-- Channel selector outer knob
	addInputEntryKey({down = devCmds.Cmd913, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel selector outer knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd913, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel selector outer knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	
	-- Channel selector inner knob
	addInputEntryKey({down = devCmds.Cmd915, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Channel selector inner knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({down = devCmds.Cmd915, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Channel selector inner knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	
	-- TACAN volume control knob
	addInputEntryKey({pressed = devCmds.Cmd917, cockpit_device_id  = devices.MAIN, value_pressed = 0.2, name = _('TACAN volume control knob - Clockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryKey({pressed = devCmds.Cmd917, cockpit_device_id  = devices.MAIN, value_pressed = -0.2, name = _('TACAN volume control knob - Counterclockwise'), category = {_('Right console'), _('TACAN')}})
	addInputEntryAxis({action = devCmds.Cmd916, name = _('TACAN volume control knob - Axis'), category = {_('Right console'), _('TACAN')}})
	
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Air Conditioning-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
	
	-- Cockpit heat rheostat
	addInputEntryKey({pressed = devCmds.Cmd575, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cockpit heat rheostat - Clockwise'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd575, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cockpit heat rheostat - Counterclockwise'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch AUTO
	addInputEntryKey({down = devCmds.Cmd577, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit temperature mode selector switch - AUTO'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd577, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit temperature mode selector switch - MANUAL'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch COLD
	addInputEntryKey({down = devCmds.Cmd578, up = devCmds.Cmd578, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Cockpit temperature mode selector switch COLD'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Cockpit temp. mode sel. switch HOT
	addInputEntryKey({down = devCmds.Cmd579, up = devCmds.Cmd579, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Cockpit temperature mode selector switch HOT'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Pitot-pitch temp. probe heaters switch
	addInputEntryKey({down = devCmds.Cmd580, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitot-pitch and temperature probe heaters switch - PITOT-PITCH TEMP. PROBE'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd580, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitot-pitch and temperature probe heaters switch - OFF'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Ventilation suit blower switch
	addInputEntryKey({down = devCmds.Cmd581, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Ventilation suit blower switch - FLYING SUIT'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd581, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Ventilation suit blower switch - OFF'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Rain-remover switch guard
	addInputEntryKey({down = devCmds.Cmd620, cockpit_device_id = devices.MAIN, value_down = 1.1, name = _('Rain-remover switch guard - OPEN'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd620, cockpit_device_id = devices.MAIN, value_down = -0.1, name = _('Rain-remover switch guard - CLOSE'), category = {_('Right console'), _('Air conditioning and pressurisation system'), _('Heating control panel')}})

	-- Rain-remover switch
	addInputEntryKey({down = devCmds.Cmd621, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rain-remover switch - ON'), category = {_('Right console'), _('Rain-remover system'), _('Heating control panel')}})
	addInputEntryKey({down = devCmds.Cmd621, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rain-remover switch - OFF'), category = {_('Right console'), _('Rain-remover system'), _('Heating control panel')}})

	-- Fresh air scoop lever
	addInputEntryKey({down = devCmds.Cmd602, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Fresh air scoop lever - Forward (open)'), category = {_('Right wall'), _('Air conditioning and pressurisation system')}})
	addInputEntryKey({down = devCmds.Cmd602, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Fresh air scoop lever - Aft (closed)'), category = {_('Right wall'), _('Air conditioning and pressurisation system')}})

	-- Eng/duct anti-ice switch
	addInputEntryKey({down = devCmds.Cmd56, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Eng/duct anti-ice switch - ON'), category = {_('Left forward panel'), _('Anti-ice')}})
	addInputEntryKey({down = devCmds.Cmd56, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Eng/duct anti-ice switch - OFF'), category = {_('Left forward panel'), _('Anti-ice')}})

	-- Canopy defogger knob
	addInputEntryKey({pressed = devCmds.Cmd164, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Canopy defogger knob - Increase'), category = {_('Right forward panel'), _('Defogger system')}})
	addInputEntryKey({pressed = devCmds.Cmd164, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Canopy defogger knob - Decrease'), category = {_('Right forward panel'), _('Defogger system')}})
	
-- Oxygen control panel
	
	-- Supply lever
	addInputEntryKey({down = devCmds.Cmd471, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Supply lever - ON'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd471, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Supply lever - OFF'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Diluter lever
	addInputEntryKey({down = devCmds.Cmd472, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Diluter lever - 100% OXYGEN'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd472, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Diluter lever - NORMAL OXYGEN'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Emergency lever
	addInputEntryKey({down = devCmds.Cmd473, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Emergency lever - EMERGENCY'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd473, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Emergency lever - NORMAL'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd474, up = devCmds.Cmd474, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Emergency lever - TEST MASK'), category = {_('Right console'), _('Oxygen system')}})


-- Suit pressure valve control panel
	
	-- Pressure suit oxygen supply lever
	addInputEntryKey({down = devCmds.Cmd475, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pressure suit oxygen supply lever - ON'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({down = devCmds.Cmd475, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pressure suit oxygen supply lever - OFF'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Low pressure warning light
	addInputEntryKey({down = devCmds.Cmd476, up = devCmds.Cmd476, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Low pressure warning light - PUSH'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd477, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Low pressure warning light - Increase'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd477, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Low pressure warning light - Decrease'), category = {_('Right console'), _('Oxygen system')}})
	
	-- Face plate heat rheostat
	addInputEntryKey({pressed = devCmds.Cmd479, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Face plate heat rheostat - Clockwise'), category = {_('Right console'), _('Oxygen system')}})
	addInputEntryKey({pressed = devCmds.Cmd479, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Face plate heat rheostat - Counterclockwise'), category = {_('Right console'), _('Oxygen system')}})

	-- Anti-G suit valve
	addInputEntryKey({down = devCmds.Cmd184, up = devCmds.Cmd184, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Anti-G suit valve'), category = {_('Left console'), _('Anti-G suit')}})
	

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Circuit Breakers-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Right console breakers panel

	-- Warning lights breaker
	addInputEntryKey({down = devCmds.Cmd592, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Warning lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd592, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Warning lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Seat actuator breaker
	addInputEntryKey({down = devCmds.Cmd593, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Seat actuator breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd593, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Seat actuator breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Oxygen indication breaker
	addInputEntryKey({down = devCmds.Cmd594, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Oxygen indication breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd594, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Oxygen indication breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Air conditioning breaker
	addInputEntryKey({down = devCmds.Cmd595, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Air conditioning breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd595, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Air conditioning breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Cockpit flood lights breaker
	addInputEntryKey({down = devCmds.Cmd596, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit flood lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd596, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit flood lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Pitot heat breaker
	addInputEntryKey({down = devCmds.Cmd597, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Pitot heat breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd597, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Pitot heat breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Rain remover breaker
	addInputEntryKey({down = devCmds.Cmd598, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rain remover breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd598, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rain remover breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Cockpit spot lights breaker
	addInputEntryKey({down = devCmds.Cmd599, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit spot lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd599, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit spot lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})

	-- Cockpit lights breaker
	addInputEntryKey({down = devCmds.Cmd600, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Cockpit lights breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	addInputEntryKey({down = devCmds.Cmd600, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Cockpit lights breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	
	-- Windshield defog breaker
	addInputEntryKey({down = devCmds.Cmd601, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Windshield defog breaker - OUT'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd601, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Windshield defog breaker - IN'), category = {_('Right console'), _('Electrical system'), _('Right console breakers panel')}})


-- Circuit breakers lateral panel
	
	-- Firing breaker
	addInputEntryKey({down = devCmds.Cmd430, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Firing breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd430, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Firing breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Camera breaker
	addInputEntryKey({down = devCmds.Cmd431, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Camera breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd431, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Camera breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Inlet air breaker
	addInputEntryKey({down = devCmds.Cmd432, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Inlet air breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd432, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Inlet air breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Radar dehydrator breaker
	addInputEntryKey({down = devCmds.Cmd433, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Radar dehydrator breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd433, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Radar dehydrator breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Engine duct anti-ice control forward breaker
	addInputEntryKey({down = devCmds.Cmd434, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Engine duct anti-ice control forward breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd434, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Engine duct anti-ice control forward breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Engine duct anti-ice control aft breaker
	addInputEntryKey({down = devCmds.Cmd435, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Engine duct anti-ice control aft breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd435, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Engine duct anti-ice control aft breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Stick shaker breaker
	addInputEntryKey({down = devCmds.Cmd436, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Stick shaker breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd436, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Stick shaker breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Rudder/aileron limit control breaker
	addInputEntryKey({down = devCmds.Cmd437, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Rudder/aileron limit control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd437, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Rudder/aileron limit control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- External tank fuel transfer breaker
	addInputEntryKey({down = devCmds.Cmd438, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('External tank fuel transfer breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd438, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('External tank fuel transfer breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear control breaker
	addInputEntryKey({down = devCmds.Cmd439, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd439, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear warning breaker
	addInputEntryKey({down = devCmds.Cmd440, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear warning breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd440, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear warning breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	
	-- Landing gear indication breaker
	addInputEntryKey({down = devCmds.Cmd441, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing gear indication breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})
	addInputEntryKey({down = devCmds.Cmd441, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing gear indication breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Circuit breakers lateral panel')}})


-- Circuit breakers panel
	
	-- Landing lights breaker
	addInputEntryKey({down = devCmds.Cmd442, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing lights breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd442, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing lights breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Anti-collision beacon breaker
	addInputEntryKey({down = devCmds.Cmd443, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-collision beacon breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd443, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-collision beacon breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Speedbrakes breaker
	addInputEntryKey({down = devCmds.Cmd444, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Speedbrakes breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd444, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Speedbrakes breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Anti-skid breaker
	addInputEntryKey({down = devCmds.Cmd445, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-skid breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd445, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-skid breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	-- Flap position breaker
	addInputEntryKey({down = devCmds.Cmd446, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Flap position breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd446, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Flap position breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Bomb arming breaker
	addInputEntryKey({down = devCmds.Cmd447, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Bomb arming breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd447, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Bomb arming breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Weapon arming breaker
	addInputEntryKey({down = devCmds.Cmd448, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Weapon arming breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd448, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Weapon arming breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- UAR warn breaker
	addInputEntryKey({down = devCmds.Cmd449, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('UAR warn breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd449, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('UAR warn breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	
	-- Trim control breaker
	addInputEntryKey({down = devCmds.Cmd450, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Trim control breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd450, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Trim control breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})

	-- Nose wheel steering breaker
	addInputEntryKey({down = devCmds.Cmd451, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Nose wheel steering breaker - OUT'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})
	addInputEntryKey({down = devCmds.Cmd451, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Nose wheel steering breaker - IN'), category = {_('Left console'), _('Electrical system'), _('Left console circuit breakers panel')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Ejection seat----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

	-- Ejection handle
	addInputEntryKey({down = iCommandPlaneEject,													name = _('Eject (3 times)'),						category = _('Ejection seat')},
		{{key = 'E', reformers = {'LCtrl'}}})

	-- Seat height adjustment actuator switch
	addInputEntryKey({down = devCmds.Cmd170, up = devCmds.Cmd170, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Seat height adjustment actuator switch - UP'), category = {_('Ejection seat')}})
	addInputEntryKey({down = devCmds.Cmd171, up = devCmds.Cmd171, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('Seat height adjustment actuator switch - DOWN'), category = {_('Ejection seat')}})

	-- Upper firing handle
	addInputEntryKey({down = devCmds.Cmd172, up = devCmds.Cmd172, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Upper firing handle (left)'), category = {_('Ejection seat')}})
	addInputEntryKey({down = devCmds.Cmd173, up = devCmds.Cmd173, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Upper firing handle (right)'), category = {_('Ejection seat')}})

	-- Lower firing handle
	addInputEntryKey({down = devCmds.Cmd174, up = devCmds.Cmd174, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Lower firing handle'), category = {_('Ejection seat')}})

	-- Upper firing handle safety pin
	addInputEntryKey({pressed = devCmds.Cmd175, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Upper firing handle safety pin INSTALL'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd175, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Upper firing handle safety pin REMOVE'),	category = {_('Ejection seat')}})

	-- Lower firing handle safety pin
	addInputEntryKey({pressed = devCmds.Cmd176, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Lower firing handle safety pin INSTALL'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd176, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Lower firing handle safety pin REMOVE'),	category = {_('Ejection seat')}})

	-- Go forward lever
	addInputEntryKey({pressed = devCmds.Cmd179, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Go forward lever - Forward'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd179, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Go forward lever - Aft'),	category = {_('Ejection seat')}})

	-- Manual override handle
	addInputEntryKey({pressed = devCmds.Cmd180, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('Manual override handle - Down'),	category = {_('Ejection seat')}})
	addInputEntryKey({pressed = devCmds.Cmd180, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('Manual override handle - Up'),	category = {_('Ejection seat')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Electronic Warfare-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- EL-70/73 RWR lights panel

	-- EL-70 light
	addInputEntryKey({down = devCmds.Cmd610, up = devCmds.Cmd610, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70 light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd611, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70 light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd611, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70 light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- FAIL light
	addInputEntryKey({down = devCmds.Cmd613, up = devCmds.Cmd613, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('FAIL light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd614, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('FAIL light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd614, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('FAIL light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- EL-73 light
	addInputEntryKey({down = devCmds.Cmd616, up = devCmds.Cmd616, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-73 light - PUSH'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd617, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-73 light - Increase'), category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd617, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-73 light - Decrease'), category = {_('Instrument panel'), _('RWR')}})

	-- EL-70/73 RWR lights panel fold forward
	addInputEntryKey({pressed = devCmds.Cmd619, cockpit_device_id = devices.MAIN,	value_pressed = 0.0,	name = _('EL-70/73 RWR lights panel fold forward - Unfold'),	category = {_('Instrument panel'), _('RWR')}})
	addInputEntryKey({pressed = devCmds.Cmd619, cockpit_device_id = devices.MAIN,	value_pressed = 1.0,	name = _('EL-70/73 RWR lights panel fold forward - Fold'),	category = {_('Instrument panel'), _('RWR')}})


-- EL-70/EL-73 RWR control panel

	-- EL-70/EL-73 volume control knob
	addInputEntryKey({pressed = devCmds.Cmd620, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70/EL-73 volume control knob - Clockwise'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd620, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70/EL-73 volume control knob - Counterclockwise'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 fail light/reset button
	addInputEntryKey({down = devCmds.Cmd621, up = devCmds.Cmd621, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70/EL-73 fail light/reset button - PUSH'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd622, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EL-70/EL-73 fail light/reset button - Increase'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd622, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EL-70/EL-73 fail light/reset button - Decrease'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 test/lamp test switch
	addInputEntryKey({down = devCmds.Cmd625, up = devCmds.Cmd625, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('EL-70/EL-73 test/lamp test switch - LAMP TEST'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd624, up = devCmds.Cmd624, cockpit_device_id = devices.MAIN ,value_down = -1.0, value_up = 0.0, name = _('EL-70/EL-73 test/lamp test switch - TEST'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70/EL-73 power switch
	addInputEntryKey({down = devCmds.Cmd626, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-70/EL-73 power switch - PWR ON'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd626, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-70/EL-73 power switch - OFF'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-70 mode selector switch
	addInputEntryKey({down = devCmds.Cmd627, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-70 mode selector switch - ACTV'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd627, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-70 mode selector switch - WRNG'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})

	-- EL-73 mode selector switch
	addInputEntryKey({down = devCmds.Cmd628, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('EL-73 mode selector switch - ACTV'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})
	addInputEntryKey({down = devCmds.Cmd628, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('EL-73 mode selector switch - WRNG'), category = {_('Right console'), _('RWR'), _('EL-70/EL-73 RWR control panel')}})


-- Countermeasures

	-- Countermeasure release
	addInputEntryKey({down = devCmds.Cmd820, up = devCmds.Cmd820, cockpit_device_id = devices.MAIN ,value_down = 1.0, value_up = 0.0, name = _('Countermeasure release button'), category = {_('Front structure'), _('Countermeasures'), _('*Essential binds*')}})


-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Lighting Controls-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Exterior Lights

	-- Exterior lights steady-off-flash
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Exterior lights steady-off-flash switch - FLASH'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Exterior lights steady-off-flash switch - OFF'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})	
	addInputEntryKey({down = devCmds.Cmd586, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Exterior lights steady-off-flash switch - STEADY'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})

	-- Exterior lights dim-bright switch
	addInputEntryKey({down = devCmds.Cmd587, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Exterior lights dim-bright switch - BRIGHT'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})
	addInputEntryKey({down = devCmds.Cmd587, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Exterior lights dim-bright switch - DIM'), category = {_('Right console'), _('Exterior lighting'), _('Lighting control panel')}})

	-- Landing-taxi light switch
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Landing-taxi light switch - LANDING'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L'}})
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Landing-taxi light switch - OFF'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L', reformers = {"LShift"}}})
	addInputEntryKey({down = devCmds.Cmd140, cockpit_device_id = devices.MAIN, value_down = -1.0, name = _('Landing-taxi light switch - TAXI'), category = {_('Left forward panel'), _('Exterior lighting')}},
		{{key = 'L', reformers = {"LCtrl"}}})

	-- Anti-collision light switch
	addInputEntryKey({down = devCmds.Cmd981, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Anti-collision light switch - ON'), category = {_('Front structure'), _('Exterior lighting')}})
	addInputEntryKey({down = devCmds.Cmd981, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Anti-collision light switch - OFF'), category = {_('Front structure'), _('Exterior lighting')}})


	-- Storm lights switch
	addInputEntryKey({down = devCmds.Cmd144, cockpit_device_id = devices.MAIN, value_down = 1.0, name = _('Storm lights switch - ON'), category = {_('Right forward panel'), _('Exterior lighting')}})
	addInputEntryKey({down = devCmds.Cmd144, cockpit_device_id = devices.MAIN, value_down = 0.0, name = _('Storm lights switch - OFF'), category = {_('Right forward panel'), _('Exterior lighting')}})

-- Cockpit Lighting

	-- Interior instrument knob
	addInputEntryKey({pressed = devCmds.Cmd582, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior instrument knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd582, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior instrument knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})

	-- Interior console knob
	addInputEntryKey({pressed = devCmds.Cmd584, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior console knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd584, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior console knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})

	-- Interior flood knob
	addInputEntryKey({pressed = devCmds.Cmd588, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Interior flood knob - Clockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})
	addInputEntryKey({pressed = devCmds.Cmd588, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Interior flood knob - Counterclockwise'), category = {_('Right console'), _('Interior lighting'), _('Lighting control panel')}})


-- Instrument spotlights

	-- Pitch trim indicator spotlight
	addInputEntryKey({pressed = devCmds.Cmd630, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Pitch trim indicator spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd630, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Pitch trim indicator spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Turn and slip indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd631, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Turn and slip indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd631, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Turn and slip indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Turn and slip indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd632, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Turn and slip indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd632, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Turn and slip indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Accelerometer upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd633, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Accelerometer upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd633, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Accelerometer upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Accelerometer lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd634, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Accelerometer lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd634, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Accelerometer lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd635, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd635, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd636, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd636, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Airspeed and Mach number indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd637, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Airspeed and Mach number indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd637, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Airspeed and Mach number indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Arresting hook release button spotlight
	-- addInputEntryKey({pressed = devCmds.Cmd638, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Arresting hook release button spotlight - Clockwise'), category = {_('Front structure'), _('Interior lighting')}}) -- MODELLED AS A FIXED DEVICE
	-- addInputEntryKey({pressed = devCmds.Cmd638, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Arresting hook release button spotlight - Counterclockwise'), category = {_('Front structure'), _('Interior lighting')}}) -- MODELLED AS A FIXED DEVICE

	-- Radioaltimeter upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd639, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radioaltimeter upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd639, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radioaltimeter upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Radioaltimeter lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd640, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Radioaltimeter lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd64, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Radioaltimeter lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Automatic pitch control system indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd641, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Automatic pitch control system indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd641, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Automatic pitch control system indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Automatic pitch control system indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd642, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Automatic pitch control system indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd642, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Automatic pitch control system indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Vertical velocity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd643, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Vertical velocity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd643, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Vertical velocity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Vertical velocity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd644, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Vertical velocity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd644, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Vertical velocity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd645, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd645, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd646, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd646, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Attitude indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd647, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Attitude indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd647, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Attitude indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd648, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd648, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd649, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd649, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Standby attitude indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd650, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Standby attitude indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd650, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Standby attitude indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd651, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd651, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd652, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd652, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Tachometer lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd653, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Tachometer lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd653, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Tachometer lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- EGT gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd654, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('EGT gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd654, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('EGT gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oil pressure gage upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd655, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oil pressure gage upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd655, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oil pressure gage upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oil pressure gage lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd656, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oil pressure gage lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd656, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oil pressure gage lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Compressor inlet temperature gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd657, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Compressor inlet temperature gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd657, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Compressor inlet temperature gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Exhaust nozzle position indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd658, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Exhaust nozzle position indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd658, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Exhaust nozzle position indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Exhaust nozzle position indicator left spotlight
	addInputEntryKey({pressed = devCmds.Cmd659, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Exhaust nozzle position indicator left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd659, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Exhaust nozzle position indicator left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Fuel flow indicator upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd660, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Fuel flow indicator upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd660, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Fuel flow indicator upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Fuel flow indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd661, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Fuel flow indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd661, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Fuel flow indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Right forward panel upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd662, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Right forward panel upper spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd662, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Right forward panel upper spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Right forward panel lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd663, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Right forward panel lower spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd663, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Right forward panel lower spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Cabin altimeter upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd664, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cabin altimeter upper spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd664, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cabin altimeter upper spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Cabin altimeter lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd665, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Cabin altimeter lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd665, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Cabin altimeter lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- No. 1 hydraulic system pressure gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd666, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('No. 1 hydraulic system pressure gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd666, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('No. 1 hydraulic system pressure gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- No. 2 hydraulic system pressure gage spotlight
	addInputEntryKey({pressed = devCmds.Cmd667, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('No. 2 hydraulic system pressure gage spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd667, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('No. 2 hydraulic system pressure gage spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd668, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd668, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd669, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd669, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Internal fuel quantity indicator lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd670, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Internal fuel quantity indicator lower spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd670, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Internal fuel quantity indicator lower spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- External fuel quantity indicator upper left spotlight
	addInputEntryKey({pressed = devCmds.Cmd671, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('External fuel quantity indicator upper left spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd671, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('External fuel quantity indicator upper left spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- External fuel quantity indicator upper right spotlight
	addInputEntryKey({pressed = devCmds.Cmd672, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('External fuel quantity indicator upper right spotlight - Clockwise'), category = {_('Instrument panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd672, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('External fuel quantity indicator upper right spotlight - Counterclockwise'), category = {_('Instrument panel'), _('Interior lighting')}})

	-- Oxygen quantity gage upper spotlight
	addInputEntryKey({pressed = devCmds.Cmd673, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oxygen quantity gage upper spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd673, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oxygen quantity gage upper spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

	-- Oxygen quantity gage lower spotlight
	addInputEntryKey({pressed = devCmds.Cmd674, cockpit_device_id  = devices.MAIN, value_pressed = -1.0, name = _('Oxygen quantity gage lower spotlight - Clockwise'), category = {_('Right forward panel'), _('Interior lighting')}})
	addInputEntryKey({pressed = devCmds.Cmd674, cockpit_device_id  = devices.MAIN, value_pressed = 1.0, name = _('Oxygen quantity gage lower spotlight - Counterclockwise'), category = {_('Right forward panel'), _('Interior lighting')}})

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Axes-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


	--addInputEntryAxis({action = iCommandPlaneRoll, 				name = _('Roll')},
	--	defaultDeviceAssignmentFor("roll"))

	addInputEntryAxis({action = globCmds.Cmd35, 					name = _('Roll')},
		defaultDeviceAssignmentFor("roll"))
		
	--addInputEntryAxis({action = iCommandPlanePitch, 				name = _('Pitch')},
	--	defaultDeviceAssignmentFor("pitch"))

	addInputEntryAxis({action = globCmds.Cmd34,						name = _('Pitch')},
		defaultDeviceAssignmentFor("pitch"))
	
	--addInputEntryAxis({action = iCommandPlaneRudder, 				name = _('Rudder')},
		--	defaultDeviceAssignmentFor("rudder"))

	addInputEntryAxis({action = globCmds.Cmd36, 					name = _('Rudder')},
		defaultDeviceAssignmentFor("rudder"))

	addInputEntryAxis({action = iCommandPlaneThrustCommon, 			name = _('Throttle')},
		defaultDeviceAssignmentFor("thrust"))


-- Wheel brake axes

addInputEntryAxis({action = iCommandLeftWheelBrake,        		name = _('Wheel Brake Left')})
addInputEntryAxis({action = iCommandRightWheelBrake,       		name = _('Wheel Brake Right')})
addInputEntryAxis({action = iCommandWheelBrake,       	 		name = _('Wheel Brakes Both')})


----------------------------------------------------------------
----------------------------------------------------------------

local resJoint
if isJoystick(deviceName) then
	resJoint = external_profile("Config/Input/Aircrafts/common_joystick_binding.lua")
	join(resJoint.axisCommands, res.axisCommands)
else
	resJoint = external_profile("Config/Input/Aircrafts/common_keyboard_binding.lua")
end

join(resJoint.keyCommands, res.keyCommands)

return resJoint
