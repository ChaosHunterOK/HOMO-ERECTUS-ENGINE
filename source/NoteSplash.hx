package;
import openfl.display.BitmapData;
import flixel.FlxSprite;
import DynamicSprite.DynamicAtlasFrames;
import flixel.FlxG;
import Judgement.TUI;
import flixel.graphics.frames.FlxAtlasFrames;
import sys.FileSystem;

class NoteSplash extends FlxSprite {

    public static var getFrames:Bool = true;
	static var gotFrames:FlxAtlasFrames = null;
    public static var oneType:Null<Bool> = null;
    var animsBuilt:Bool = false;
    var builtOneType:Bool = true;
    var builtMania:Int = -1;

    public function new(xPos:Float,yPos:Float,?c:Int,?mania:Int) {
        if (c == null) c = 0;
        super(xPos,yPos);

        //setAnims(c);
        setupNoteSplash(xPos,yPos,c,mania);
    }
    public function setupNoteSplash(xPos:Float, yPos:Float, ?c:Int, ?mania:Int) {
        if (c == null) c = 0;
        if (mania == null) mania = PlayState.SONG.mania;
        velocity.y = 0;
        acceleration.y = 0;

        setAnims(c, mania);

        alpha = 0.6;
        animation.play("note"+c+"-"+FlxG.random.int(0,1), true);
		animation.curAnim.frameRate = 24 + FlxG.random.int(-2, 2);
        if (animation.curAnim.frameRate < 6)
            animation.curAnim.frameRate = 6;
        updateHitbox();
        offset.set(0, 0);
        setPosition(xPos - width * 0.5, yPos - height * 0.5);
    }
    private function setAnims(c:Int, mania:Int) {
        var curUiType:TUI = Reflect.field(Judgement.uiJson, PlayState.SONG.uiType);
        if (PlayState.SONG == null) {
            trace("smth judgement ui error");
            return;
        }
        var splashOneType:Bool = false;
        if (oneType != null)
            splashOneType = oneType;
        else if (curUiType != null && curUiType.splashOneType != null)
            splashOneType = curUiType.splashOneType;

        //frames = DynamicAtlasFrames.fromSparrow(SUtil.getPath() + 'assets/images/custom_ui/ui_packs/${curUiType.uses}/noteSplashes.png',
        //SUtil.getPath() + 'assets/images/custom_ui/ui_packs/${curUiType.uses}/noteSplashes.xml');

        if (getFrames) {
            getFrames = false;
            gotFrames = DynamicAtlasFrames.fromSparrow(SUtil.getPath() + 'assets/images/custom_ui/ui_packs/${curUiType.uses}/noteSplashes.png',
            SUtil.getPath() + 'assets/images/custom_ui/ui_packs/${curUiType.uses}/noteSplashes.xml');
        }
        if (frames != gotFrames) {
            frames = gotFrames;
            animsBuilt = false;
        }

        if (frames == null) return;

        var maniaNow = mania;
        if (!animsBuilt || builtOneType != splashOneType || builtMania != maniaNow) {
            animation.destroyAnimations();
            animsBuilt = true;
            builtOneType = splashOneType;
            builtMania = maniaNow;
        }
        else if (!splashOneType || animation.getByName("note" + c + "-0") != null)
            return;

        if (splashOneType) {
            animation.addByPrefix("note" + c + "-0", "note impact 1", 24, false);
            animation.addByPrefix("note" + c + "-1", "note impact 2", 24, false);
            return;
        }
        
        var ammo = Main.ammo[maniaNow];
        var maniaIdx = switch (ammo) {
            case 6: 1;
            case 7: 2;
            case 9: 3;
            default: 0;
        };
        for (lane in 0...ammo)
        {
            var color = Note.colArray[Note.maniaData[maniaIdx][lane]];
            var spacing = color == "blue" ? "  " : " ";
            animation.addByPrefix("note" + lane + "-0", "note impact 1" + spacing + color, 24, false);
            animation.addByPrefix("note" + lane + "-1", "note impact 2" + spacing + color, 24, false);
        }

    }
    override public function update(elapsed) {
        if (animation.curAnim.finished) {
            // club pengiun is
            kill();
        }
        super.update(elapsed);
    }
}