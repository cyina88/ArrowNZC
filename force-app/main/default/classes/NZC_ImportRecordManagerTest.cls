/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_ImportRecordManagerTest {

    @IsTest
    static void testConstructorBase() {
        NZC_ImportRecordManager manager = new NZC_ImportRecordManager();
        System.assertEquals(0, manager.importRecordsMap.size(), 'expected map to exist but be blank');
    }

    @IsTest
    static void testConstructorBase_withArgs() {
        Integer recordCount = 100;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('constructorTestImportManager', recordCount);
        insert emissionsSources;
        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        NZC_ImportRecordManager manager = new NZC_ImportRecordManager(importRecords);
        System.assertEquals(recordCount, manager.importRecordsMap.size(), 'expected map to exist with all records');
    }

    @IsTest
    static void testLoadImportRecords() {
        NZC_ImportRecordManager manager = new NZC_ImportRecordManager();

        Integer recordCount = 100;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('constructorTestImportManagerLoad', recordCount);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;
        manager.loadImportRecords(importRecords);

        System.assertEquals(recordCount, manager.importRecordsMap.size(), 'expected map to exist with all records loaded after');
    }

    @IsTest
    static void TestSetDoNotDeletePreviousRecords() {
        NZC_ImportRecordManager manager = new NZC_ImportRecordManager();
        System.assert(manager.runRecordDelete, 'expected delete true as default');
        manager.SetDoNotDeletePreviousRecords();
        System.assert(!manager.runRecordDelete, 'Expected delete not to run');
    }

    @IsTest
    static void testDeleteEURRecords() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('deleteEURRecords', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();
        List<AirTravelEnrgyUse> airRecords = new List<AirTravelEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            AirTravelEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createAirTravelUse('deleteEURRecords'+i, (50*i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            airRecords.add(generatedRecord);
        }
        insert airRecords;

        Integer airCount = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];

        Test.startTest();
        NZC_ImportRecordManager.handleImportDeleteTrigger(importRecords);
        Test.stopTest();

        Integer airCountAfter = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];

        System.assertNotEquals(0, airCount, 'no initial records');
        System.assertEquals(0, airCountAfter, 'records not deleted');
    }

    @IsTest
    static void testProcess() {
        Integer amt = 10;

        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('deleteEURRecords', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Integer airCount = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];

        NZC_ImportRecordManager manager = new NZC_ImportRecordManager(importRecords);
        Test.startTest();
        manager.process();
        Test.stopTest();

        Integer airCountAfter = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];

        System.assertEquals(0, airCount, 'expected no air records at start');
        System.assertNotEquals(0, airCountAfter, 'did not create new records');
    }

    @IsTest
    static void testProcess_duringUpdateTrigger_withUnitConversion() {
        // verify unit conversion does update in memory values
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        String expectedUnit = 'UsGallons';
        String startUnit = 'Liters';
        Decimal L_TO_G = 0.264172;

        // create conversion matrix
        NZC_UnitConversionUtil.createUnitConversionMatrix(new List<UnitConversionValue__mdt>{
                NZC_ImportRecord_DataFactory.createUnitConversionValue('Liters', expectedUnit, L_TO_G)
        });

        // create conversion mapping
        NZC_ImportRecord_DataFactory.populateUnitConversionsMappingMTD('VehicleEnergyUse', expectedUnit, 'ConsumptionUnit__c', 'ConsumptionValue__c');
        Decimal unconvertedUnitAmount = 1000;

        OtherEmssnFctrSet otherEmissionSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('ImportServiceCreateEmissionSets');
        insert otherEmissionSet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (String s : new List<String>{'Gasoline', 'Diesel'}) {
            setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, otherEmissionSet.Id));
        }
        insert setItemsList;

        VehicleAssetEmssnSrc vehicleAsset = NZC_ImportRecord_DataFactory.createVehiclAsset('ImportServiceCreateVehicle',otherEmissionSet.Id);
        insert vehicleAsset;

        ImportRecord__c testRecord = NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(unconvertedUnitAmount, unconvertedUnitAmount, vehicleAsset.Id);
        insert testRecord;

        // fire trigger but don't split record
        NZC_ImportCustomSettings.doTriggerOnUpdate = true;
        NZC_ImportCustomSettings.doSplitRecords = false;
        testRecord.ShouldProcessImportRecord__c = true;

        Test.startTest();
        update testRecord;
        Test.stopTest();

        // expecting unit conversion to modify cloned records in memory
        // expect non modified records to be the records updated with errors and not save the unit converted records
        ImportRecord__c afterUpdateRecord = [
                SELECT Id, ConsumptionUnit__c, ShouldProcessImportRecord__c
                FROM ImportRecord__c
                WHERE Id =: testRecord.Id
        ];

        Assert.areEqual(startUnit, testRecord.ConsumptionUnit__c, 'did not start with correct unit');
        Assert.areEqual(afterUpdateRecord.ConsumptionUnit__c, testRecord.ConsumptionUnit__c, 'In memory unit conversion should not have been saved');
        Assert.isTrue(testRecord.ShouldProcessImportRecord__c, 'initial record should have process flag');
        Assert.isFalse(afterUpdateRecord.ShouldProcessImportRecord__c, 'updated record should have process flag removed');

        VehicleAssetEnrgyUse vehicleUse = [
                SELECT Id, FuelConsumptionUnit
                FROM VehicleAssetEnrgyUse
                WHERE ImportRecord__c =: testRecord.Id
        ];

        Assert.areEqual(expectedUnit, vehicleUse.FuelConsumptionUnit, 'unit was not converted during update trigger');
    }
}