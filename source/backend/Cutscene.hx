package backend;

import CoolUtil;
import DialogueBox;
import FNFAssets;
import PlayState;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

@:access(PlayState)
class Cutscene
{
	public static function customIntro(state:PlayState, ?dialogueBox:DialogueBox):Void
	{
		var goodJson = CoolUtil.parseJson(FNFAssets.getText(SUtil.getPath() + 'assets/images/custom_cutscenes/cutscenes.json'));
		if (!Reflect.hasField(goodJson, PlayState.SONG.cutsceneType))
		{
			schoolIntro(state, dialogueBox);
			return;
		}

		state.inCutscene = true;
		state.makeHaxeState(
			"cutscene",
			SUtil.getPath() + "assets/images/custom_cutscenes/" + PlayState.SONG.cutsceneType + '/',
			"../" + Reflect.field(goodJson, PlayState.SONG.cutsceneType)
		);
	}

	public static function schoolIntro(state:PlayState, ?dialogueBox:DialogueBox, intro:Bool = true):Void
	{
		var black:FlxSprite = new FlxSprite(-100, -100).makeGraphic(FlxG.width * 2, FlxG.height * 2, FlxColor.BLACK);
		black.scrollFactor.set();
		state.add(black);

		state.inCutscene = true;

		if (PlayState.SONG.cutsceneType == 'angry-senpai')
			state.remove(black);

		new FlxTimer().start(0.3, function(tmr:FlxTimer)
		{
			black.alpha -= 0.15;

			if (black.alpha > 0)
				tmr.reset(0.3);
			else
			{
				if (dialogueBox != null)
					state.add(dialogueBox);
				else if (intro)
					state.startCountdown();
				else
					state.endForReal();

				state.remove(black);
			}
		});
	}
}

