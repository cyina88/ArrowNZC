/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_UnitConversionUtilTest {

    private static final Decimal KM_TO_MILE = 0.621371;
    private static final Decimal L_TO_G = 0.264172;

    @IsTest
    static void testConvertUnits() {
        createUnitConversionMatrix();
        Decimal initialValue = 10;
        Decimal expectedValue = initialValue * KM_TO_MILE;

        Decimal results = NZC_UnitConversionUtil.convertUnits(initialValue, 'Kilometers', 'Miles');

        System.assertEquals(expectedValue, results, 'Did not get expected conversion');
    }

    @IsTest
    static void testConvertUnits_inverse() {
        createUnitConversionMatrix();
        Decimal initialValue = 10;
        Decimal expectedValue = initialValue * (1 / KM_TO_MILE);

        Decimal results = NZC_UnitConversionUtil.convertUnits(initialValue, 'Miles', 'Kilometers');

        System.assertEquals(expectedValue, results, 'Did not get expected inverse conversion');
    }

    @IsTest
    static void testGetConversionFactor_negative() {
        createUnitConversionMatrix();
        System.assertEquals(null, NZC_UnitConversionUtil.getConversionFactor('',null), 'expected no result for bad input');
    }

    @IsTest
    static void testCreateHashKey() {
        Integer hash = NZC_UnitConversionUtil.createHashKey(new List<String>{'testkey'});
        System.assertNotEquals(-1, hash, 'did not return hash');
    }

    @IsTest
    static void testCreateHashKey_bulk() {
        Integer hash = NZC_UnitConversionUtil.createHashKey(new List<String>{'test1','test2','test3','test4','test5','test6','test7','test8','test9','test10','test11'});
        System.assertNotEquals(-1, hash, 'did not return hash');
    }

    private static void createUnitConversionMatrix() {
        NZC_UnitConversionUtil.createUnitConversionMatrix(new List<UnitConversionValue__mdt>{
                NZC_ImportRecord_DataFactory.createUnitConversionValue('Kilometers', 'Miles', KM_TO_MILE),
                NZC_ImportRecord_DataFactory.createUnitConversionValue('Liters', 'Gallons', L_TO_G)
        });
    }
}