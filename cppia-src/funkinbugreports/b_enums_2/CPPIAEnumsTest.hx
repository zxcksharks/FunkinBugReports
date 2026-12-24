package funkinbugreports.b_enums_2;

/**
 * This test (`b_enums_2`) documents the failure of HScript to access CPPIA enums with parameters.
 * 
 * HScript has its own folder which makes this slightly painful for organization.
 * Enable/start this test with `SHIFT + 2`.
 * 
 * Expected behavior:
 *  - HScript can access the enum.
 * Observed behavior:
 *  - HScript throws 'Invalid access to field'.
 */
enum CPPIAEnumsTest
{
  NoParams;
  Params(v:Float);
}