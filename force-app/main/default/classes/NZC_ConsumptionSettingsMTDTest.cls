/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_ConsumptionSettingsMTDTest {

    @IsTest
    static void testBaseSettingsExist() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        System.assertNotEquals(0, NZC_ConsumptionSettingsMTD.consumptionSettings.size(), 'No base setting populated');
    }

    @IsTest
    static void testGetConsumptionMapping() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        String settingRequested = 'AirTravel';
        NZC_ImportRecord_DataFactory.populateConsumptionMappingsMTD(settingRequested,'FromField','ToField','Default');

        ConsumptionSetting__mdt baseSetting = NZC_ConsumptionSettingsMTD.consumptionSettings.get(settingRequested.toUpperCase());
        List<ConsumptionMapping__mdt> results = NZC_ConsumptionSettingsMTD.getConsumptionMapping(baseSetting.Id);

        System.assertNotEquals(0, results.size(), 'did not return a field mapping');
    }

    @IsTest
    static void testGetUnitConversions() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        String settingRequested = 'AirTravel';
        NZC_ImportRecord_DataFactory.populateUnitConversionsMappingMTD(settingRequested,'allowedUnit','unitFieldName','unitValueFieldName');

        ConsumptionSetting__mdt baseSetting = NZC_ConsumptionSettingsMTD.consumptionSettings.get(settingRequested.toUpperCase());
        List<ConsumptionUnitConversion__mdt> results = NZC_ConsumptionSettingsMTD.getUnitConversions(baseSetting.Id);

        System.assertNotEquals(0, results.size(), 'did not return a unit mapping');
    }
}