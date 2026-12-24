package funkinbugreports.z_compile.a_json2object_1;

import json2object.JsonWriter;

/**
 * This test (`a_json2object_1`) documents the failure of CPPIA to be usable with json2object.
 * Compilation works, but attempting to load the mod shows that it has erroneously compiled the class `Type`,
 * which is blacklisted causing the mod to not be loaded.
 * 
 * We actually know the source of this issue! It's this function here:
 * https://github.com/FunkinCrew/json2object/blob/dc945d58c1239a6ab6e37e0a6c128387193c9af5/src/json2object/writer/DataBuilder.hx#145
 * which is the function `makeArrayWriter()` in `DataBuilder.hx`, which has `Type.typeof()` used in it.
 * 
 * Realistically all that needs to be done to fix it is make a wrapper for this function.
 * If you can't reproduce it, um... that's my fault, because I can't test this snippet myself.
 * It's already fixed on my end and I really don't want to recompile... just know that we know why it happens!
 * 
 * The compilation flag for this test is `A_JSON_TEST`.
 * See the `README.md` in the `z_compile` folder for more info.
 * 
 * Expected behavior:
 *  - Compiled CPPIA is usable ingame with no problems.
 * Observed behavior:
 *  - CPPIA is compiled with the blacklisted type `Type`, which results to the mod being forcibly disabled.
 */
#if A_JSON_TEST
@:forward()
@:jcustomwrite(funkinbugreports.z_compile.a_json2object_1.CPPIAJsonTest.jsonWrite)
abstract CPPIAJsonTest(CPPIAJsonTestRaw) to CPPIAJsonTestRaw
{
  public function new(data:CPPIAJsonTestRaw)
  {
    this = data;
  }

  private static function jsonWrite(lvl:CPPIAJsonTestRaw):String
  {
    var level:CPPIAJsonTestRaw = lvl;
    var writer:JsonWriter<CPPIAJsonTestRaw> = new JsonWriter<CPPIAJsonTestRaw>();
    return writer.write(level);
  }
}

typedef CPPIAJsonTestRaw =
{
  var problem:Array<Int>;
}
#else
// Do nothing.
class CPPIAJsonTest {}
#end