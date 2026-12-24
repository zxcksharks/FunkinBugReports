package funkinbugreports.a_setters_1;

import lime.app.Application;

/**
 * This test (`a_setters_1`) documents the occurence of segfaults during specific setter interactions.
 * If it doesn't become apparent, this was lifted from a script regarding Window Manipulation.
 * 
 * HScript has its own folder which makes this slightly painful for organization.
 * Enable/start this test with `SHIFT + 1`.
 * 
 * Expected behavior:
 *  - Setting `pos` works fine and passes the call through
 * Observed behavior:
 *  - The value indeed gets set, but will eventually result in a segfault (really fast!)
 */
class CPPIASetterTest
{
  public var unit:Unit = new Unit(WinUnit.DISPLAY_PERCENT, 0.0, true);

  /**
   * Q: Why is this Dynamic?
   * 
   * A: This can be set with (see below) `WinUnit`, `WinUnit2`, or simply `Float`,
   *    even if the internally stored value & ultimately returned value is the underlying `Float` value.
   */
  public var pos(get, set):Dynamic;

  public function get_pos():Dynamic return unit.value;

  public function set_pos(v:Dynamic):Dynamic return unit.value = v;

  public function new()
  {
  }
}

/**
 * I decided to keep this the same as from the origin script from where I encountered the issue.
 * 
 * WinUnit, WinUnit2, and WindowUnit used to be consolidated into one enum (WindowUnit),
 * however this caused typing/match issues and added more checks where only WinUnit would be expected.
 * 
 * Also because I'm way too lazy to revert this back.
 */
enum abstract WinUnit(String) from String to String
{
  var PIXEL = 'pixel';
  var WINDOW_PERCENT = 'window';
  var DISPLAY_PERCENT = 'display';
}

enum WinUnit2
{
  Pixel(value:Float);
  WindowPercent(value:Float);
  DisplayPercent(value:Float);
}

class WindowUnit
{
  // Used in arguments
  public function Pixel(value:Dynamic) return WinUnit2.Pixel(value);

  public function WindowPercent(value:Dynamic) return WinUnit2.WindowPercent(value);

  public function DisplayPercent(value:Dynamic) return WinUnit2.DisplayPercent(value);

  // Used in storage
  public final PIXEL:String = WinUnit.PIXEL;
  public final WINDOW_PERCENT:String = WinUnit.WINDOW_PERCENT;
  public final DISPLAY_PERCENT:String = WinUnit.DISPLAY_PERCENT;
}

class Unit
{
  public static final PERCENT_SCALING:Float = 100.0;
  public static var displayWidth(get, never):Float;
  public static var displayHeight(get, never):Float;

  public static function get_displayWidth() return Application.current.window.display.bounds.width;

  public static function get_displayHeight() return Application.current.window.display.bounds.height;

  private var _value:Float;
  private var _unit:WinUnit;

  public var value(get, set):Dynamic;
  public var unit(get, set):WinUnit;
  public var horizontal:Bool;
  public var pixel(default, null):Float;

  public function new(unit:WinUnit, value:Float, horizontal:Bool)
  {
    this._unit = unit;
    this.value = value;
    this.horizontal = horizontal;
  }

  public function get_value():Dynamic return _value;

  public function get_unit():WinUnit return _unit;

  public function set_value(value:Dynamic):Dynamic
  {
    switch (value)
    {
      case WinUnit2.Pixel(v):
        this._value = v;
        this._unit = WinUnit.PIXEL;
      case WinUnit2.WindowPercent(v):
        this._value = v;
        this._unit = WinUnit.WINDOW_PERCENT;
      case WinUnit2.DisplayPercent(v):
        this._value = v;
        this._unit = WinUnit.DISPLAY_PERCENT;
      default: // Do this, otherwise we get an "Incompatible pattern" compilation error
        switch (value)
        {
          case WinUnit.PIXEL | WinUnit.WINDOW_PERCENT | WinUnit.DISPLAY_PERCENT:
            this.unit = value;
          default:
            if (value is Float) this._value = value; else throw 'ERROR: `.value` can only be a Float!';
        }
    }
    this.pixel = Unit.convert(this.horizontal, WinUnit.PIXEL, this._unit, this._value);
    return this._value;
  }

  public function set_unit(value:WinUnit):WinUnit
  {
    switch (value)
    {
      case WinUnit.PIXEL | WinUnit.WINDOW_PERCENT | WinUnit.DISPLAY_PERCENT:
        this._value = Unit.convert(this.horizontal, value, this._unit, this._value);
        this._unit = value;
      default:
        throw 'ERROR: `.unit` can only be a WindowUnit, did you mistype something?';
    }
    this.pixel = Unit.convert(this.horizontal, WinUnit.PIXEL, this._unit, this._value);
    return this.unit;
  }

  public function set(?unit:WinUnit, ?value:Float)
  {
    this._unit = unit ?? this._unit;
    this.value = value ?? this._value;
  }

  public static function convert(horizontal:Bool, toUnit:WinUnit, fromUnit:WinUnit, value:Float):Float
  {
    var windowFactor:Float = horizontal ? 1280 : 720;
    var displayFactor:Float = horizontal ? Unit.displayWidth : Unit.displayHeight;

    switch (fromUnit)
    {
      case WinUnit.PIXEL:
        switch (toUnit)
        {
          case WinUnit.WINDOW_PERCENT:
            return value / windowFactor * Unit.PERCENT_SCALING;
          case WinUnit.DISPLAY_PERCENT:
            return value / displayFactor * Unit.PERCENT_SCALING;
          case WinUnit.PIXEL:
            return value;
        }
      case WinUnit.WINDOW_PERCENT:
        switch (toUnit)
        {
          case WinUnit.PIXEL:
            return value * windowFactor / Unit.PERCENT_SCALING;
          case WinUnit.DISPLAY_PERCENT:
            return value / displayFactor * windowFactor;
          case WinUnit.WINDOW_PERCENT:
            return value;
        }
      case WinUnit.DISPLAY_PERCENT:
        switch (toUnit)
        {
          case WinUnit.PIXEL:
            return value * displayFactor / Unit.PERCENT_SCALING;
          case WinUnit.WINDOW_PERCENT:
            return value / windowFactor * displayFactor;
          case WinUnit.DISPLAY_PERCENT:
            return value;
        }
    }

    throw 'ERROR: Unit couldn\'t be converted!';
  }
}
