package;

import flixel.FlxG;
import flixel.input.FlxInput;
import flixel.input.actions.FlxAction;
import flixel.input.actions.FlxActionInput;
import flixel.input.actions.FlxActionInputDigital;
import flixel.input.actions.FlxActionManager;
import flixel.input.actions.FlxActionSet;
import flixel.input.gamepad.FlxGamepadButton;
import flixel.input.gamepad.FlxGamepadInputID;
import flixel.input.keyboard.FlxKey;
#if mobile
import flixel.group.FlxGroup;
import android.FlxHitbox;
import android.FlxVirtualPad;
import flixel.ui.FlxButton;
#end

enum abstract Action(String) to String from String
{
	var UP = "up";
	var LEFT = "left";
	var RIGHT = "right";
	var DOWN = "down";
	var UP_P = "up-press";
	var LEFT_P = "left-press";
	var RIGHT_P = "right-press";
	var DOWN_P = "down-press";
	var UP_R = "up-release";
	var LEFT_R = "left-release";
	var RIGHT_R = "right-release";
	var DOWN_R = "down-release";
	var UP_MENU = "up-menu";
	var LEFT_MENU = "left-menu";
	var RIGHT_MENU = "right-menu";
	var DOWN_MENU = "down-menu";
	var UP_MENU_H = "up-menu-hold";
	var LEFT_MENU_H = "left-menu-hold";
	var RIGHT_MENU_H = "right-menu-hold";
	var DOWN_MENU_H = "down-menu-hold";
	var ACCEPT = "accept";
	var SECONDARY = "secondary";
	var TERTIARY = "tertiary";
	var BACK = "back";
	var PAUSE = "pause";
	var RESET = "reset";
	var CHEAT = "cheat";
	var LEFT_TAB = "left-tab";
	var RIGHT_TAB = "right-tab";

	var A1 = 'a1';
	var A2 = 'a2';
	var A3 = 'a3';
	var A4 = 'a4';
	var A5 = 'a5';
	var A6 = 'a6';
	var A7 = 'a7';

	var A1_P = 'a1-press';
	var A2_P = 'a2-press';
	var A3_P = 'a3-press';
	var A4_P = 'a4-press';
	var A5_P = 'a5-press';
	var A6_P = 'a6-press';
	var A7_P = 'a7-press';

	var A1_R = 'a1-release';
	var A2_R = 'a2-release';
	var A3_R = 'a3-release';
	var A4_R = 'a4-release';
	var A5_R = 'a5-release';
	var A6_R = 'a6-release';
	var A7_R = 'a7-release';

	var B1 = 'b1';
	var B2 = 'b2';
	var B3 = 'b3';
	var B4 = 'b4';
	var B5 = 'b5';
	var B6 = 'b6';
	var B7 = 'b7';
	var B8 = 'b8';
	var B9 = 'b9';

	var B1_P = 'b1-press';
	var B2_P = 'b2-press';
	var B3_P = 'b3-press';
	var B4_P = 'b4-press';
	var B5_P = 'b5-press';
	var B6_P = 'b6-press';
	var B7_P = 'b7-press';
	var B8_P = 'b8-press';
	var B9_P = 'b9-press';

	var B1_R = 'b1-release';
	var B2_R = 'b2-release';
	var B3_R = 'b3-release';
	var B4_R = 'b4-release';
	var B5_R = 'b5-release';
	var B6_R = 'b6-release';
	var B7_R = 'b7-release';
	var B8_R = 'b8-release';
	var B9_R = 'b9-release';
}

enum Device
{
	Keys;
	Gamepad(id:Int);
}

/**
 * Since, in many cases multiple actions should use similar keys, we don't want the
 * rebinding UI to list every action. ActionBinders are what the user percieves as
 * an input so, for instance, they can't set jump-press and jump-release to different keys.
 */
enum Control
{
	UP;
	LEFT;
	RIGHT;
	DOWN;
	RESET;
	ACCEPT;
	BACK;
	PAUSE;
	CHEAT;
	SECONDARY;
	TERTIARY;
	LEFT_MENU;
	RIGHT_MENU;
	UP_MENU;
	DOWN_MENU;
	LEFT_TAB;
	RIGHT_TAB;

	A1;
	A2;
	A3;
	A4;
	A5;
	A6;
	A7;

	B1;
	B2;
	B3;
	B4;
	B5;
	B6;
	B7;
	B8;
	B9;
}

enum KeyboardScheme
{
	Solo(dfjk:Bool);
	Duo(first:Bool);
	None;
	Custom;
}

/**
 * A list of actions that a player would invoke via some input device.
 * Uses FlxActions to funnel various inputs to a single action.
 */
@:allow(PlayState)
class Controls extends FlxActionSet
{
	var _up = new FlxActionDigital(Action.UP);
	var _left = new FlxActionDigital(Action.LEFT);
	var _right = new FlxActionDigital(Action.RIGHT);
	var _down = new FlxActionDigital(Action.DOWN);
	var _upP = new FlxActionDigital(Action.UP_P);
	var _leftP = new FlxActionDigital(Action.LEFT_P);
	var _rightP = new FlxActionDigital(Action.RIGHT_P);
	var _downP = new FlxActionDigital(Action.DOWN_P);
	var _upR = new FlxActionDigital(Action.UP_R);
	var _leftR = new FlxActionDigital(Action.LEFT_R);
	var _rightR = new FlxActionDigital(Action.RIGHT_R);
	var _downR = new FlxActionDigital(Action.DOWN_R);
	var _menuLeft = new FlxActionDigital(Action.LEFT_MENU);
	var _menuRight = new FlxActionDigital(Action.RIGHT_MENU);
	var _menuUp = new FlxActionDigital(Action.UP_MENU);
	var _menuDown = new FlxActionDigital(Action.DOWN_MENU);
	var _menuLeftHold = new FlxActionDigital(Action.LEFT_MENU_H);
	var _menuRightHold = new FlxActionDigital(Action.RIGHT_MENU_H);
	var _menuUpHold = new FlxActionDigital(Action.UP_MENU_H);
	var _menuDownHold = new FlxActionDigital(Action.DOWN_MENU_H);
	var _accept = new FlxActionDigital(Action.ACCEPT);
	var _back = new FlxActionDigital(Action.BACK);
	var _pause = new FlxActionDigital(Action.PAUSE);
	var _reset = new FlxActionDigital(Action.RESET);
	var _cheat = new FlxActionDigital(Action.CHEAT);
	var _secondary = new FlxActionDigital(Action.SECONDARY);
	var _tertiary = new FlxActionDigital(Action.TERTIARY);
	var _leftTab = new FlxActionDigital(Action.LEFT_TAB);
	var _rightTab = new FlxActionDigital(Action.RIGHT_TAB);

	var _a1 = new FlxActionDigital(Action.A1);
	var _a2 = new FlxActionDigital(Action.A2);
	var _a3 = new FlxActionDigital(Action.A3);
	var _a4 = new FlxActionDigital(Action.A4);
	var _a5 = new FlxActionDigital(Action.A5);
	var _a6 = new FlxActionDigital(Action.A6);
	var _a7 = new FlxActionDigital(Action.A7);

	var _a1P = new FlxActionDigital(Action.A1_P);
	var _a2P = new FlxActionDigital(Action.A2_P);
	var _a3P = new FlxActionDigital(Action.A3_P);
	var _a4P = new FlxActionDigital(Action.A4_P);
	var _a5P = new FlxActionDigital(Action.A5_P);
	var _a6P = new FlxActionDigital(Action.A6_P);
	var _a7P = new FlxActionDigital(Action.A7_P);

	var _a1R = new FlxActionDigital(Action.A1_R);
	var _a2R = new FlxActionDigital(Action.A2_R);
	var _a3R = new FlxActionDigital(Action.A3_R);
	var _a4R = new FlxActionDigital(Action.A4_R);
	var _a5R = new FlxActionDigital(Action.A5_R);
	var _a6R = new FlxActionDigital(Action.A6_R);
	var _a7R = new FlxActionDigital(Action.A7_R);

	var _b1 = new FlxActionDigital(Action.B1);
	var _b2 = new FlxActionDigital(Action.B2);
	var _b3 = new FlxActionDigital(Action.B3);
	var _b4 = new FlxActionDigital(Action.B4);
	var _b5 = new FlxActionDigital(Action.B5);
	var _b6 = new FlxActionDigital(Action.B6);
	var _b7 = new FlxActionDigital(Action.B7);
	var _b8 = new FlxActionDigital(Action.B8);
	var _b9 = new FlxActionDigital(Action.B9);

	var _b1P = new FlxActionDigital(Action.B1_P);
	var _b2P = new FlxActionDigital(Action.B2_P);
	var _b3P = new FlxActionDigital(Action.B3_P);
	var _b4P = new FlxActionDigital(Action.B4_P);
	var _b5P = new FlxActionDigital(Action.B5_P);
	var _b6P = new FlxActionDigital(Action.B6_P);
	var _b7P = new FlxActionDigital(Action.B7_P);
	var _b8P = new FlxActionDigital(Action.B8_P);
	var _b9P = new FlxActionDigital(Action.B9_P);

	var _b1R = new FlxActionDigital(Action.B1_R);
	var _b2R = new FlxActionDigital(Action.B2_R);
	var _b3R = new FlxActionDigital(Action.B3_R);
	var _b4R = new FlxActionDigital(Action.B4_R);
	var _b5R = new FlxActionDigital(Action.B5_R);
	var _b6R = new FlxActionDigital(Action.B6_R);
	var _b7R = new FlxActionDigital(Action.B7_R);
	var _b8R = new FlxActionDigital(Action.B8_R);
	var _b9R = new FlxActionDigital(Action.B9_R);

	var byName:Map<String, FlxActionDigital> = [];

	public var gamepadsAdded:Array<Int> = [];
	public var keyboardScheme = KeyboardScheme.None;

	public var UP_MENU(get, never):Bool; inline function get_UP_MENU() return _menuUp.check();
	public var DOWN_MENU(get, never):Bool; inline function get_DOWN_MENU() return _menuDown.check();
	public var LEFT_MENU(get, never):Bool; inline function get_LEFT_MENU() return _menuLeft.check();
	public var RIGHT_MENU(get, never):Bool; inline function get_RIGHT_MENU() return _menuRight.check();
	public var UP_MENU_H(get, never):Bool; inline function get_UP_MENU_H() return _menuUpHold.check();
	public var DOWN_MENU_H(get, never):Bool; inline function get_DOWN_MENU_H() return _menuDownHold.check();
	public var LEFT_MENU_H(get, never):Bool; inline function get_LEFT_MENU_H() return _menuLeftHold.check();
	public var RIGHT_MENU_H(get, never):Bool; inline function get_RIGHT_MENU_H() return _menuRightHold.check();

	public var UP(get, never):Bool; inline function get_UP() return _up.check();
	public var LEFT(get, never):Bool; inline function get_LEFT() return _left.check();
	public var RIGHT(get, never):Bool; inline function get_RIGHT() return _right.check();
	public var DOWN(get, never):Bool; inline function get_DOWN() return _down.check();
	public var UP_P(get, never):Bool; inline function get_UP_P() return _upP.check();
	public var LEFT_P(get, never):Bool; inline function get_LEFT_P() return _leftP.check();
	public var RIGHT_P(get, never):Bool; inline function get_RIGHT_P() return _rightP.check();
	public var DOWN_P(get, never):Bool; inline function get_DOWN_P() return _downP.check();
	public var UP_R(get, never):Bool; inline function get_UP_R() return _upR.check();
	public var LEFT_R(get, never):Bool; inline function get_LEFT_R() return _leftR.check();
	public var RIGHT_R(get, never):Bool; inline function get_RIGHT_R() return _rightR.check();
	public var DOWN_R(get, never):Bool; inline function get_DOWN_R() return _downR.check();

	public var ACCEPT(get, never):Bool; inline function get_ACCEPT() return _accept.check();
	public var BACK(get, never):Bool; inline function get_BACK() return _back.check();
	public var PAUSE(get, never):Bool; inline function get_PAUSE() return _pause.check();
	public var SECONDARY(get, never):Bool; inline function get_SECONDARY() return _secondary.check();
	public var TERTIARY(get, never):Bool; inline function get_TERTIARY() return _tertiary.check();
	public var LEFT_TAB(get, never):Bool; inline function get_LEFT_TAB() return _leftTab.check();
	public var RIGHT_TAB(get, never):Bool; inline function get_RIGHT_TAB() return _rightTab.check();
	public var RESET(get, never):Bool; inline function get_RESET() return _reset.check();
	public var CHEAT(get, never):Bool; inline function get_CHEAT() return _cheat.check();

	public var A1(get, never):Bool; inline function get_A1() return _a1.check();
	public var A2(get, never):Bool; inline function get_A2() return _a2.check();
	public var A3(get, never):Bool; inline function get_A3() return _a3.check();
	public var A4(get, never):Bool; inline function get_A4() return _a4.check();
	public var A5(get, never):Bool; inline function get_A5() return _a5.check();
	public var A6(get, never):Bool; inline function get_A6() return _a6.check();
	public var A7(get, never):Bool; inline function get_A7() return _a7.check();

	public var A1_P(get, never):Bool; inline function get_A1_P() return _a1P.check();
	public var A2_P(get, never):Bool; inline function get_A2_P() return _a2P.check();
	public var A3_P(get, never):Bool; inline function get_A3_P() return _a3P.check();
	public var A4_P(get, never):Bool; inline function get_A4_P() return _a4P.check();
	public var A5_P(get, never):Bool; inline function get_A5_P() return _a5P.check();
	public var A6_P(get, never):Bool; inline function get_A6_P() return _a6P.check();
	public var A7_P(get, never):Bool; inline function get_A7_P() return _a7P.check();

	public var A1_R(get, never):Bool; inline function get_A1_R() return _a1R.check();
	public var A2_R(get, never):Bool; inline function get_A2_R() return _a2R.check();
	public var A3_R(get, never):Bool; inline function get_A3_R() return _a3R.check();
	public var A4_R(get, never):Bool; inline function get_A4_R() return _a4R.check();
	public var A5_R(get, never):Bool; inline function get_A5_R() return _a5R.check();
	public var A6_R(get, never):Bool; inline function get_A6_R() return _a6R.check();
	public var A7_R(get, never):Bool; inline function get_A7_R() return _a7R.check();

	public var B1(get, never):Bool; inline function get_B1() return _b1.check();
	public var B2(get, never):Bool; inline function get_B2() return _b2.check();
	public var B3(get, never):Bool; inline function get_B3() return _b3.check();
	public var B4(get, never):Bool; inline function get_B4() return _b4.check();
	public var B5(get, never):Bool; inline function get_B5() return _b5.check();
	public var B6(get, never):Bool; inline function get_B6() return _b6.check();
	public var B7(get, never):Bool; inline function get_B7() return _b7.check();
	public var B8(get, never):Bool; inline function get_B8() return _b8.check();
	public var B9(get, never):Bool; inline function get_B9() return _b9.check();

	public var B1_P(get, never):Bool; inline function get_B1_P() return _b1P.check();
	public var B2_P(get, never):Bool; inline function get_B2_P() return _b2P.check();
	public var B3_P(get, never):Bool; inline function get_B3_P() return _b3P.check();
	public var B4_P(get, never):Bool; inline function get_B4_P() return _b4P.check();
	public var B5_P(get, never):Bool; inline function get_B5_P() return _b5P.check();
	public var B6_P(get, never):Bool; inline function get_B6_P() return _b6P.check();
	public var B7_P(get, never):Bool; inline function get_B7_P() return _b7P.check();
	public var B8_P(get, never):Bool; inline function get_B8_P() return _b8P.check();
	public var B9_P(get, never):Bool; inline function get_B9_P() return _b9P.check();

	public var B1_R(get, never):Bool; inline function get_B1_R() return _b1R.check();
	public var B2_R(get, never):Bool; inline function get_B2_R() return _b2R.check();
	public var B3_R(get, never):Bool; inline function get_B3_R() return _b3R.check();
	public var B4_R(get, never):Bool; inline function get_B4_R() return _b4R.check();
	public var B5_R(get, never):Bool; inline function get_B5_R() return _b5R.check();
	public var B6_R(get, never):Bool; inline function get_B6_R() return _b6R.check();
	public var B7_R(get, never):Bool; inline function get_B7_R() return _b7R.check();
	public var B8_R(get, never):Bool; inline function get_B8_R() return _b8R.check();
	public var B9_R(get, never):Bool; inline function get_B9_R() return _b9R.check();
	static final LANE_CONTROLS:Array<Control> = [
		Control.A1, Control.A2, Control.A3, Control.A4, Control.A5, Control.A6, Control.A7,
		Control.B1, Control.B2, Control.B3, Control.B4, Control.B5, Control.B6, Control.B7, Control.B8, Control.B9
	];

	static final DEFAULT_SAVE_KEYS:Array<{name:String, keys:Array<FlxKey>}> = [
		{name: "left", keys: [FlxKey.D]},
		{name: "down", keys: [FlxKey.F]},
		{name: "up", keys: [FlxKey.J]},
		{name: "right", keys: [FlxKey.K]},
		{name: "A1", keys: [FlxKey.S]},
		{name: "A2", keys: [FlxKey.D]},
		{name: "A3", keys: [FlxKey.F]},
		{name: "A4", keys: [FlxKey.SPACE]},
		{name: "A5", keys: [FlxKey.H]},
		{name: "A6", keys: [FlxKey.J]},
		{name: "A7", keys: [FlxKey.K]},
		{name: "B1", keys: [FlxKey.A]},
		{name: "B2", keys: [FlxKey.S]},
		{name: "B3", keys: [FlxKey.D]},
		{name: "B4", keys: [FlxKey.F]},
		{name: "B5", keys: [FlxKey.SPACE]},
		{name: "B6", keys: [FlxKey.H]},
		{name: "B7", keys: [FlxKey.J]},
		{name: "B8", keys: [FlxKey.K]},
		{name: "B9", keys: [FlxKey.L]}
	];

	public function new(name, scheme:KeyboardScheme = None)
	{
		super(name);
		for (action in [
			_up, _left, _right, _down,
			_upP, _leftP, _rightP, _downP,
			_upR, _leftR, _rightR, _downR,
			_accept, _back, _pause, _reset, _cheat, _secondary, _tertiary,
			_menuDown, _menuDownHold, _menuLeft, _menuLeftHold, _menuRight, _menuRightHold, _menuUp, _menuUpHold,
			_leftTab, _rightTab,
			_a1, _a2, _a3, _a4, _a5, _a6, _a7,
			_a1P, _a2P, _a3P, _a4P, _a5P, _a6P, _a7P,
			_a1R, _a2R, _a3R, _a4R, _a5R, _a6R, _a7R,
			_b1, _b2, _b3, _b4, _b5, _b6, _b7, _b8, _b9,
			_b1P, _b2P, _b3P, _b4P, _b5P, _b6P, _b7P, _b8P, _b9P,
			_b1R, _b2R, _b3R, _b4R, _b5R, _b6R, _b7R, _b8R, _b9R
		])
			add(action);

		for (action in digitalActions)
			byName[action.name] = action;

		setKeyboardScheme(scheme, false);
	}

	#if mobile
	public var trackedinputsUI:Array<FlxActionInput> = [];
	public var trackedinputsNOTES:Array<FlxActionInput> = [];

	inline function addTracked(action:FlxActionDigital, button:FlxButton, state:FlxInputState, tracked:Array<FlxActionInput>)
	{
		var input = new FlxActionInputDigitalIFlxInput(button, state);
		tracked.push(input);
		action.add(input);
	}

	public function addbuttonNOTES(action:FlxActionDigital, button:FlxButton, state:FlxInputState)
		addTracked(action, button, state, trackedinputsNOTES);

	public function addbuttonUI(action:FlxActionDigital, button:FlxButton, state:FlxInputState)
		addTracked(action, button, state, trackedinputsUI);

	public function setHitBox(hitbox:FlxHitbox, mania:Int = 0)
	{
		function n(control:Control, button:FlxButton)
			forEachBound(control, (action, state) -> addbuttonNOTES(action, button, state));

		switch (mania)
		{
			case 0:
				n(Control.UP, hitbox.buttonUp);
				n(Control.DOWN, hitbox.buttonDown);
				n(Control.LEFT, hitbox.buttonLeft);
				n(Control.RIGHT, hitbox.buttonRight);
			case 1:
				n(Control.A1, hitbox.buttonLeft);
				n(Control.A2, hitbox.buttonUp);
				n(Control.A3, hitbox.buttonRight);
				n(Control.A4, hitbox.buttonLeft2);
				n(Control.A5, hitbox.buttonDown);
				n(Control.A6, hitbox.buttonRight2);
			case 2:
				n(Control.A1, hitbox.buttonLeft);
				n(Control.A2, hitbox.buttonUp);
				n(Control.A3, hitbox.buttonRight);
				n(Control.A4, hitbox.buttonMiddle);
				n(Control.A5, hitbox.buttonLeft2);
				n(Control.A6, hitbox.buttonDown);
				n(Control.A7, hitbox.buttonRight2);
			case 3:
				n(Control.B1, hitbox.buttonUp);
				n(Control.B2, hitbox.buttonDown);
				n(Control.B3, hitbox.buttonLeft);
				n(Control.B4, hitbox.buttonRight);
				n(Control.B5, hitbox.buttonMiddle);
				n(Control.B6, hitbox.buttonUp2);
				n(Control.B7, hitbox.buttonDown2);
				n(Control.B8, hitbox.buttonLeft2);
				n(Control.B9, hitbox.buttonRight2);
		}
	}

	public function setVirtualPadUI(virtualPad:FlxVirtualPad, ?DPad:FlxDPadMode, ?Action:FlxActionMode)
	{
		bindDPad(virtualPad, DPad, Control.UP_MENU, Control.DOWN_MENU, Control.LEFT_MENU, Control.RIGHT_MENU, trackedinputsUI);
		bindPadActions(virtualPad, Action, true, trackedinputsUI);
	}

	public function setVirtualPadNOTES(virtualPad:FlxVirtualPad, ?DPad:FlxDPadMode, ?Action:FlxActionMode)
	{
		bindDPad(virtualPad, DPad, Control.UP, Control.DOWN, Control.LEFT, Control.RIGHT, trackedinputsNOTES);
		bindPadActions(virtualPad, Action, false, trackedinputsNOTES);
	}

	function bindDPad(pad:FlxVirtualPad, mode:Null<FlxDPadMode>, up:Control, down:Control, left:Control, right:Control, tracked:Array<FlxActionInput>)
	{
		if (mode == null)
			return;

		function b(control:Control, button:FlxButton)
			forEachBound(control, (action, state) -> addTracked(action, button, state, tracked));

		switch (mode)
		{
			case UP_DOWN:
				b(up, pad.buttonUp);
				b(down, pad.buttonDown);
			case LEFT_RIGHT:
				b(left, pad.buttonLeft);
				b(right, pad.buttonRight);
			case UP_LEFT_RIGHT:
				b(up, pad.buttonUp);
				b(left, pad.buttonLeft);
				b(right, pad.buttonRight);
			case FULL | RIGHT_FULL:
				b(up, pad.buttonUp);
				b(down, pad.buttonDown);
				b(left, pad.buttonLeft);
				b(right, pad.buttonRight);
			case DUO:
				b(up, pad.buttonUp);
				b(down, pad.buttonDown);
				b(left, pad.buttonLeft);
				b(right, pad.buttonRight);
				b(up, pad.buttonUp2);
				b(down, pad.buttonDown2);
				b(left, pad.buttonLeft2);
				b(right, pad.buttonRight2);
			case NONE:
		}
	}

	function bindPadActions(pad:FlxVirtualPad, mode:Null<FlxActionMode>, ui:Bool, tracked:Array<FlxActionInput>)
	{
		if (mode == null)
			return;

		function b(control:Control, button:FlxButton)
			forEachBound(control, (action, state) -> addTracked(action, button, state, tracked));

		switch (mode)
		{
			case A:
				b(Control.ACCEPT, pad.buttonA);
			case B:
				b(Control.BACK, pad.buttonB);
			case D | NONE:
				// nothing
			case A_B_C:
				b(Control.ACCEPT, pad.buttonA);
				b(Control.BACK, pad.buttonB);
				if (ui)
					b(Control.RESET, pad.buttonC);
			case A_B_X_Y | A_B_C_X_Y_Z:
				b(Control.ACCEPT, pad.buttonA);
				b(Control.BACK, pad.buttonB);
				if (!ui)
					b(Control.RESET, pad.buttonY);
			default: // A_B, A_B_7, A_B_E, A_B_C_X_Y, FULL
				b(Control.ACCEPT, pad.buttonA);
				b(Control.BACK, pad.buttonB);
		}
	}

	public function removeFlxInput(Tinputs:Array<FlxActionInput>)
	{
		if (Tinputs == null || Tinputs.length == 0)
			return;

		for (action in this.digitalActions)
		{
			var i = action.inputs.length;
			while (i-- > 0)
			{
				var input = action.inputs[i];
				if (Tinputs.indexOf(input) != -1)
					action.remove(input);
			}
		}
	}
	#end

	// inline
	public function checkByName(name:Action):Bool
	{
		#if debug
		if (!byName.exists(name))
			throw 'Invalid name: $name';
		#end
		return byName[name].check();
	}

	public function getDialogueName(action:FlxActionDigital):String
	{
		var input = action.inputs[0];
		return switch input.device
		{
			case KEYBOARD: '[${(input.inputID : FlxKey)}]';
			case GAMEPAD: '(${(input.inputID : FlxGamepadInputID)})';
			case device: throw 'unhandled device: $device';
		}
	}

	public function getDialogueNameFromToken(token:String):String
	{
		return getDialogueName(getActionFromControl(Control.createByName(token.toUpperCase())));
	}

	function getActionFromControl(control:Control):FlxActionDigital
	{
		return switch (control)
		{
			case UP: _up;
			case DOWN: _down;
			case LEFT: _left;
			case RIGHT: _right;
			case ACCEPT: _accept;
			case BACK: _back;
			case PAUSE: _pause;
			case RESET: _reset;
			case CHEAT: _cheat;
			case SECONDARY: _secondary;
			case TERTIARY: _tertiary;
			case UP_MENU: _menuUp;
			case DOWN_MENU: _menuDown;
			case LEFT_MENU: _menuLeft;
			case RIGHT_MENU: _menuRight;
			case RIGHT_TAB: _rightTab;
			case LEFT_TAB: _leftTab;

			case A1: _a1;
			case A2: _a2;
			case A3: _a3;
			case A4: _a4;
			case A5: _a5;
			case A6: _a6;
			case A7: _a7;

			case B1: _b1;
			case B2: _b2;
			case B3: _b3;
			case B4: _b4;
			case B5: _b5;
			case B6: _b6;
			case B7: _b7;
			case B8: _b8;
			case B9: _b9;
		}
	}

	static function init():Void
	{
		var actions = new FlxActionManager();
		FlxG.inputs.add(actions);
	}
	static inline function triple(func:FlxActionDigital->FlxInputState->Void, held:FlxActionDigital, pressed:FlxActionDigital, released:FlxActionDigital)
	{
		func(held, PRESSED);
		func(pressed, JUST_PRESSED);
		func(released, JUST_RELEASED);
	}

	/**
	 * Calls a function passing each action bound by the specified control
	 * @param control
	 * @param func
	 */
	function forEachBound(control:Control, func:FlxActionDigital->FlxInputState->Void)
	{
		switch (control)
		{
			case UP: triple(func, _up, _upP, _upR);
			case LEFT: triple(func, _left, _leftP, _leftR);
			case RIGHT: triple(func, _right, _rightP, _rightR);
			case DOWN: triple(func, _down, _downP, _downR);
			case ACCEPT: func(_accept, JUST_PRESSED);
			case BACK: func(_back, JUST_PRESSED);
			case PAUSE: func(_pause, JUST_PRESSED);
			case RESET: func(_reset, JUST_PRESSED);
			case CHEAT: func(_cheat, JUST_PRESSED);
			case SECONDARY: func(_secondary, JUST_PRESSED);
			case TERTIARY: func(_tertiary, JUST_PRESSED);
			case LEFT_MENU:
				func(_menuLeft, JUST_PRESSED);
				func(_menuLeftHold, PRESSED);
			case RIGHT_MENU:
				func(_menuRight, JUST_PRESSED);
				func(_menuRightHold, PRESSED);
			case UP_MENU:
				func(_menuUp, JUST_PRESSED);
				func(_menuUpHold, PRESSED);
			case DOWN_MENU:
				func(_menuDown, JUST_PRESSED);
				func(_menuDownHold, PRESSED);
			case LEFT_TAB: func(_leftTab, JUST_PRESSED);
			case RIGHT_TAB: func(_rightTab, JUST_PRESSED);

			case A1: triple(func, _a1, _a1P, _a1R);
			case A2: triple(func, _a2, _a2P, _a2R);
			case A3: triple(func, _a3, _a3P, _a3R);
			case A4: triple(func, _a4, _a4P, _a4R);
			case A5: triple(func, _a5, _a5P, _a5R);
			case A6: triple(func, _a6, _a6P, _a6R);
			case A7: triple(func, _a7, _a7P, _a7R);

			case B1: triple(func, _b1, _b1P, _b1R);
			case B2: triple(func, _b2, _b2P, _b2R);
			case B3: triple(func, _b3, _b3P, _b3R);
			case B4: triple(func, _b4, _b4P, _b4R);
			case B5: triple(func, _b5, _b5P, _b5R);
			case B6: triple(func, _b6, _b6P, _b6R);
			case B7: triple(func, _b7, _b7P, _b7R);
			case B8: triple(func, _b8, _b8P, _b8R);
			case B9: triple(func, _b9, _b9P, _b9R);
		}
	}

	public function replaceBinding(control:Control, device:Device, ?toAdd:Int, ?toRemove:Int)
	{
		if (toAdd == toRemove)
			return;

		switch (device)
		{
			case Keys:
				if (toRemove != null)
					unbindKeys(control, [toRemove]);
				if (toAdd != null)
					bindKeys(control, [toAdd]);

			case Gamepad(id):
				if (toRemove != null)
					unbindButtons(control, id, [toRemove]);
				if (toAdd != null)
					bindButtons(control, id, [toAdd]);
		}
	}

	public function copyFrom(controls:Controls, ?device:Device)
	{
		for (name => action in controls.byName)
		{
			var target = byName[name];
			for (input in action.inputs)
			{
				if (device == null || isDevice(input, device))
					target.add(cast input);
			}
		}

		switch (device)
		{
			case null:
				// add all
				for (gamepad in controls.gamepadsAdded)
					if (!gamepadsAdded.contains(gamepad))
						gamepadsAdded.push(gamepad);

				mergeKeyboardScheme(controls.keyboardScheme);

			case Gamepad(id):
				gamepadsAdded.push(id);
			case Keys:
				mergeKeyboardScheme(controls.keyboardScheme);
		}
	}

	inline public function copyTo(controls:Controls, ?device:Device)
		controls.copyFrom(this, device);

	function mergeKeyboardScheme(scheme:KeyboardScheme):Void
	{
		if (scheme != None)
		{
			switch (keyboardScheme)
			{
				case None:
					keyboardScheme = scheme;
				default:
					keyboardScheme = Custom;
			}
		}
	}

	/**
	 * Sets all actions that pertain to the binder to trigger when the supplied keys are used.
	 * If binder is a literal you can inline this
	 */
	public function bindKeys(control:Control, keys:Array<FlxKey>)
		inline forEachBound(control, (action, state) -> addKeys(action, keys, state));

	public function unbindKeys(control:Control, keys:Array<FlxKey>)
		inline forEachBound(control, (action, _) -> removeKeys(action, keys));

	inline static function addKeys(action:FlxActionDigital, keys:Array<FlxKey>, state:FlxInputState)
	{
		for (key in keys)
			action.addKey(key, state);
	}

	static function removeKeys(action:FlxActionDigital, keys:Array<FlxKey>)
	{
		var i = action.inputs.length;
		while (i-- > 0)
		{
			var input = action.inputs[i];
			if (input.device == KEYBOARD && keys.indexOf(cast input.inputID) != -1)
				action.remove(input);
		}
	}
	static function ensureSavedKeys():Void
	{
		var data = FlxG.save.data;
		if (!Reflect.hasField(data, "keys") || data.keys == null)
			data.keys = {};

		for (entry in DEFAULT_SAVE_KEYS)
			if (!(Reflect.field(data.keys, entry.name) is Array))
				Reflect.setField(data.keys, entry.name, entry.keys.copy());
	}

	inline function bindSaved(control:Control, field:String)
		bindKeys(control, Reflect.field(FlxG.save.data.keys, field));

	function bindMenuKeys()
	{
		bindKeys(Control.UP_MENU, [W, FlxKey.UP]);
		bindKeys(Control.DOWN_MENU, [S, FlxKey.DOWN]);
		bindKeys(Control.LEFT_MENU, [A, FlxKey.LEFT]);
		bindKeys(Control.RIGHT_MENU, [D, FlxKey.RIGHT]);
	}
	function bindSavedScheme(includeLanes:Bool)
	{
		bindSaved(Control.UP, "up");
		bindSaved(Control.DOWN, "down");
		bindSaved(Control.LEFT, "left");
		bindSaved(Control.RIGHT, "right");
		bindMenuKeys();
		bindKeys(Control.ACCEPT, [Z, SPACE, ENTER]);
		bindKeys(Control.BACK, [BACKSPACE, ESCAPE]);
		bindKeys(Control.PAUSE, [P, ENTER, ESCAPE]);
		bindKeys(Control.RESET, [R]);
		bindKeys(Control.SECONDARY, [E]);
		bindKeys(Control.TERTIARY, [Q]);
		bindKeys(Control.LEFT_TAB, [Q]);
		bindKeys(Control.RIGHT_TAB, [E]);

		if (includeLanes)
			for (lane in LANE_CONTROLS)
				bindSaved(lane, Type.enumConstructor(lane));
	}

	public function setKeyboardScheme(scheme:KeyboardScheme, reset = true)
	{
		if (reset)
			removeKeyboard();

		keyboardScheme = scheme;
		ensureSavedKeys();

		switch (scheme)
		{
			// Keys are always rebinded before playstate starts. Note that this totally breaks menuing lol.
			case Solo(_):
				bindSavedScheme(true);

			case Duo(true):
				bindKeys(Control.UP, [W, K]);
				bindKeys(Control.DOWN, [S, J]);
				bindKeys(Control.LEFT, [A, H]);
				bindKeys(Control.RIGHT, [D, L]);
				bindKeys(Control.ACCEPT, [G, Z]);
				bindKeys(Control.BACK, [Q]);
				bindKeys(Control.PAUSE, [ONE]);
				bindKeys(Control.RESET, [R]);
				bindKeys(Control.SECONDARY, [E]);
				bindKeys(Control.TERTIARY, [T]);
				bindMenuKeys();

			case Duo(false):
				bindKeys(Control.UP, [FlxKey.UP, PERIOD]);
				bindKeys(Control.DOWN, [FlxKey.DOWN, C]);
				bindKeys(Control.LEFT, [FlxKey.LEFT, X]);
				bindKeys(Control.RIGHT, [FlxKey.RIGHT, SLASH]);
				bindKeys(Control.ACCEPT, [O]);
				bindKeys(Control.BACK, [P]);
				bindKeys(Control.PAUSE, [ENTER]);
				bindKeys(Control.RESET, [BACKSPACE]);
				bindKeys(Control.SECONDARY, [BACKSLASH]);
				bindKeys(Control.TERTIARY, [RBRACKET]);
				bindMenuKeys();
				bindKeys(Control.LEFT_TAB, [RBRACKET]);
				bindKeys(Control.RIGHT_TAB, [BACKSLASH]);

			case None: // nothing

			case Custom:
				bindSavedScheme(false);
		}
	}
	inline function removeInputsWhere(shouldRemove:FlxActionInput->Bool)
	{
		for (action in this.digitalActions)
		{
			var i = action.inputs.length;
			while (i-- > 0)
			{
				var input = action.inputs[i];
				if (shouldRemove(input))
					action.remove(input);
			}
		}
	}

	function removeKeyboard()
	{
		removeInputsWhere(input -> input.device == KEYBOARD);
	}

	public function addGamepad(id:Int, ?buttonMap:Map<Control, Array<FlxGamepadInputID>>):Void
	{
		gamepadsAdded.push(id);

		if (buttonMap == null)
			return;

		for (control => buttons in buttonMap)
			bindButtons(control, id, buttons);
	}

	public function removeGamepad(deviceID:Int = FlxInputDeviceID.ALL):Void
	{
		removeInputsWhere(input -> isGamepad(input, deviceID));

		if (deviceID == FlxInputDeviceID.ALL)
			gamepadsAdded.splice(0, gamepadsAdded.length);
		else
			gamepadsAdded.remove(deviceID);
	}

	public function addDefaultGamepad(id:Int):Void
	{
		#if !switch
		addGamepad(id, [
			Control.ACCEPT => [A],
			Control.BACK => [B],
			Control.UP => [DPAD_UP, LEFT_STICK_DIGITAL_UP, Y],
			Control.DOWN => [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN, A],
			Control.LEFT => [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT, X],
			Control.RIGHT => [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT, B],
			Control.UP_MENU => [DPAD_UP, LEFT_STICK_DIGITAL_UP],
			Control.DOWN_MENU => [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN],
			Control.LEFT_MENU => [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT],
			Control.RIGHT_MENU => [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT],
			Control.PAUSE => [START],
			Control.SECONDARY => [RIGHT_SHOULDER],
			Control.TERTIARY => [LEFT_SHOULDER],
			Control.LEFT_TAB => [LEFT_SHOULDER],
			Control.RIGHT_TAB => [RIGHT_SHOULDER]
			// Control.RESET => [Y]
			// gamepads should not need to reset
		]);
		#else
		addGamepad(id, [
			//Swap A and B for switch
			Control.ACCEPT => [B],
			Control.BACK => [A],
			Control.UP => [DPAD_UP, LEFT_STICK_DIGITAL_UP, RIGHT_STICK_DIGITAL_UP],
			Control.DOWN => [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN, RIGHT_STICK_DIGITAL_DOWN],
			Control.LEFT => [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT, RIGHT_STICK_DIGITAL_LEFT],
			Control.RIGHT => [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT, RIGHT_STICK_DIGITAL_RIGHT],
			Control.PAUSE => [START],
			//Swap Y and X for switch
			Control.RESET => [Y],
			Control.CHEAT => [X]
		]);
		#end
	}

	/**
	 * Sets all actions that pertain to the binder to trigger when the supplied buttons are used.
	 */
	public function bindButtons(control:Control, id:Int, buttons:Array<FlxGamepadInputID>)
		inline forEachBound(control, (action, state) -> addButtons(action, buttons, state, id));

	/**
	 * Removes the supplied buttons from all actions that pertain to the binder.
	 */
	public function unbindButtons(control:Control, gamepadID:Int, buttons:Array<FlxGamepadInputID>)
		inline forEachBound(control, (action, _) -> removeButtons(action, gamepadID, buttons));

	inline static function addButtons(action:FlxActionDigital, buttons:Array<FlxGamepadInputID>, state:FlxInputState, id:Int)
	{
		for (button in buttons)
			action.addGamepad(button, state, id);
	}

	static function removeButtons(action:FlxActionDigital, gamepadID:Int, buttons:Array<FlxGamepadInputID>)
	{
		var i = action.inputs.length;
		while (i-- > 0)
		{
			var input = action.inputs[i];
			if (isGamepad(input, gamepadID) && buttons.indexOf(cast input.inputID) != -1)
				action.remove(input);
		}
	}

	public static var controlsFromStringMap:Map<String, Control> = [
		"up" => UP,
		"down" => DOWN,
		"left" => LEFT,
		"right" => RIGHT,
		"up-menu" => UP_MENU,
		"left-menu" => LEFT_MENU,
		"down-menu" => DOWN_MENU,
		"right-menu" => RIGHT_MENU,
		"accept" => ACCEPT,
		"secondary" => SECONDARY,
		"tertiary" => TERTIARY,
		"back" => BACK,
		"pause" => PAUSE,
		"reset" => RESET,
		"cheat" => CHEAT,
		"left-tab" => LEFT_TAB,
		"right-tab" => RIGHT_TAB
	];

	public function getInputsFor(control:Control, device:Device, ?list:Array<Int>):Array<Int>
	{
		if (list == null)
			list = [];

		var inputs = getActionFromControl(control).inputs;
		switch (device)
		{
			case Keys:
				for (input in inputs)
					if (input.device == KEYBOARD)
						list.push(input.inputID);
			case Gamepad(id):
				for (input in inputs)
					if (input.deviceID == id)
						list.push(input.inputID);
		}
		return list;
	}

	public function removeDevice(device:Device)
	{
		switch (device)
		{
			case Keys:
				setKeyboardScheme(None);
			case Gamepad(id):
				removeGamepad(id);
		}
	}

	static function isDevice(input:FlxActionInput, device:Device)
	{
		return switch device
		{
			case Keys: input.device == KEYBOARD;
			case Gamepad(id): isGamepad(input, id);
		}
	}

	inline static function isGamepad(input:FlxActionInput, deviceID:Int)
		return input.device == GAMEPAD && (deviceID == FlxInputDeviceID.ALL || input.deviceID == deviceID);
}
