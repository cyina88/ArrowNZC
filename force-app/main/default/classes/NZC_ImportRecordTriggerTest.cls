/**
 * Created by mverigin on 5/4/23.
 */

@IsTest
private without sharing class NZC_ImportRecordTriggerTest {

    @IsTest
    static void testTriggerInsert() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        Integer consumptionAmt = 1000;

        OtherEmssnFctrSet otherEmissionSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('ImportServiceCreateEmissionSets');
        insert otherEmissionSet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (String s : new List<String>{'Gasoline', 'Diesel'}) {
            setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, otherEmissionSet.Id));
        }
        insert setItemsList;

        VehicleAssetEmssnSrc vehicleAsset = NZC_ImportRecord_DataFactory.createVehiclAsset('ImportServiceCreateVehicle',otherEmissionSet.Id);
        insert vehicleAsset;

        ImportRecord__c testRecord = NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(consumptionAmt, consumptionAmt, vehicleAsset.Id);

        // fire trigger but don't split record
        NZC_ImportCustomSettings.doTriggerOnInsert = true;
        NZC_ImportCustomSettings.doSplitRecords = false;

        Integer childRecordCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        Test.startTest();
        insert testRecord;
        Test.stopTest();

        ImportRecord__c afterUpdateRecord = [
                SELECT Id, ShouldProcessImportRecord__c
                FROM ImportRecord__c
                WHERE Id =: testRecord.Id
        ];
        Integer childRecordCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        Assert.areEqual(0, childRecordCount, 'should be no initial records');
        Assert.areNotEqual(0, childRecordCountAfter, 'records should be created on insert');

        Assert.isTrue(testRecord.ShouldProcessImportRecord__c, 'initial record should have process flag');
        Assert.isFalse(afterUpdateRecord.ShouldProcessImportRecord__c, 'updated record should have process flag removed');
    }

    @IsTest
    static void testTriggerUpdate() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        Integer consumptionAmt = 1000;

        OtherEmssnFctrSet otherEmissionSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('ImportServiceCreateEmissionSets');
        insert otherEmissionSet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (String s : new List<String>{'Gasoline', 'Diesel'}) {
            setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, otherEmissionSet.Id));
        }
        insert setItemsList;

        VehicleAssetEmssnSrc vehicleAsset = NZC_ImportRecord_DataFactory.createVehiclAsset('ImportServiceCreateVehicle',otherEmissionSet.Id);
        insert vehicleAsset;

        ImportRecord__c testRecord = NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(consumptionAmt, consumptionAmt, vehicleAsset.Id);
        insert testRecord;

        // fire trigger but don't split record
        NZC_ImportCustomSettings.doTriggerOnUpdate = true;
        NZC_ImportCustomSettings.doSplitRecords = false;

        Integer childRecordCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        Test.startTest();
        update testRecord;
        Test.stopTest();

        ImportRecord__c afterUpdateRecord = [
                SELECT Id, ShouldProcessImportRecord__c
                FROM ImportRecord__c
                WHERE Id =: testRecord.Id
        ];
        Integer childRecordCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        Assert.areEqual(0, childRecordCount, 'should be no initial records');
        Assert.areNotEqual(0, childRecordCountAfter, 'records should be created on insert');

        Assert.isTrue(testRecord.ShouldProcessImportRecord__c, 'initial record should have process flag');
        Assert.isFalse(afterUpdateRecord.ShouldProcessImportRecord__c, 'updated record should have process flag removed');
    }

    @IsTest
    static void testScreenRecordsWithoutProcessFlag() {
        Integer recordsToCreate = 100;
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        List<ImportRecord__c> recordsToScreen = new List<ImportRecord__c>();

        for (Integer i = 0; i < recordsToCreate; i++) {
            recordsToScreen.add(new ImportRecord__c(ShouldProcessImportRecord__c = true, CreationErrors__c = ''));
            recordsToScreen.add(new ImportRecord__c(ShouldProcessImportRecord__c = false, CreationErrors__c = ''));
        }

        Integer nonErrorRecordCount = [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c != NULL];
        Integer errorRecordCount = [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c = NULL];

        NZC_ImportCustomSettings.doTriggerOnInsert = true;
        Test.startTest();
        insert recordsToScreen;
        Test.stopTest();

        Integer nonErrorRecordCountAfter = [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c != NULL];
        Integer errorRecordCountAfter = [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c = NULL];
        Integer totalCount = [SELECT COUNT() FROM ImportRecord__c];

        Assert.areEqual(0, nonErrorRecordCount, 'should have no initial records');
        Assert.areEqual(0, errorRecordCount, 'should have no initial records');
        Assert.areEqual(recordsToCreate * 2, totalCount, 'did not create as many records as expected');

        Assert.areEqual(recordsToCreate, nonErrorRecordCountAfter, 'After insert half of records should have been screened out');
        Assert.areEqual(recordsToCreate, errorRecordCountAfter, 'After insert half of records should have been processed and errored');
    }

    @IsTest
    static void testDeleteChildRecords() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        List<Scope3EmssnSrc> otherAssetsList = new List<Scope3EmssnSrc>();
        while (otherAssetsList.size() < 5) {
            otherAssetsList.add(NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceDelete' + otherAssetsList.size()));
        }
        insert otherAssetsList;

        List<ImportRecord__c> importRecordList = new List<ImportRecord__c>();
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(15000, otherAssetsList.get(0).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse(1500, 10000, otherAssetsList.get(1).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicGroundEnergyUse(5001, 6050, otherAssetsList.get(2).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicHotelEnergyUse(5, 20, otherAssetsList.get(3).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicRentalEnergyUse(2500, otherAssetsList.get(4).Id));

        List<OtherEmssnFctrSet> otherEmissionSetsList = new List<OtherEmssnFctrSet>();
        while (otherEmissionSetsList.size() < 2) {
            otherEmissionSetsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionSet('importServiceOtherEmissionSets' + otherEmissionSetsList.size()));
        }
        insert otherEmissionSetsList;

        ElectricityEmssnFctrSet electricitySet = NZC_ImportRecord_DataFactory.createElectricityEmissionSet('importServiceElectricitySet');
        insert electricitySet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (String s : new List<String>{'Gasoline', 'Diesel'}) {
            setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, otherEmissionSetsList.get(1).Id));
        }
        insert setItemsList;

        StnryAssetEnvrSrc  stationaryAsset = NZC_ImportRecord_DataFactory.createStationaryAsset('importServiceStationary', otherEmissionSetsList.get(0).Id, electricitySet.Id);
        insert stationaryAsset;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicStationaryEnergyUse(15000, stationaryAsset.Id));

        VehicleAssetEmssnSrc vehicleAsset = NZC_ImportRecord_DataFactory.createVehiclAsset('importServiceVehicle', otherEmissionSetsList.get(1).Id);
        insert vehicleAsset;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(1003, 5015, vehicleAsset.Id));

        insert importRecordList;

        AirTravelEnrgyUse airUse = NZC_ImportRecord_DataFactory.createAirTravelUse('importServiceAir', 15000, otherAssetsList.get(0).Id);
        airUse.ImportRecord__c = importRecordList.get(0).Id;

        FrgtHaulingEnrgyUse freighUse = NZC_ImportRecord_DataFactory.createFreightUse('importServiceFrght', 10000, 1500, otherAssetsList.get(1).Id);
        freighUse.ImportRecord__c = importRecordList.get(1).Id;

        GroundTravelEnrgyUse groundUse = NZC_ImportRecord_DataFactory.createGroundUse('importServiceGround', 5001, 6050, otherAssetsList.get(2).Id);
        groundUse.ImportRecord__c = importRecordList.get(2).Id;

        HotelStayEnrgyUse hotelUse = NZC_ImportRecord_DataFactory.createHotelUse('importServiceHotel', 20, otherAssetsList.get(3).Id);
        hotelUse.ImportRecord__c = importRecordList.get(3).Id;

        RentalCarEnrgyUse rentalUse = NZC_ImportRecord_DataFactory.createRentalCarUse('importServiceRental', 2500, otherAssetsList.get(4).Id);
        rentalUse.ImportRecord__c = importRecordList.get(4).Id;

        StnryAssetEnrgyUse stationaryUse = NZC_ImportRecord_DataFactory.createStationaryUse('importServiceStationary', 1000, stationaryAsset.Id);
        stationaryUse.ImportRecord__c = importRecordList.get(5).Id;

        VehicleAssetEnrgyUse vehicleUse = NZC_ImportRecord_DataFactory.createVehicleEnergyUse('importServiceVehicle', 1003, 5015, vehicleAsset.Id);
        vehicleUse.ImportRecord__c = importRecordList.get(6).Id;

        List<SObject> energyUseList = new List<SObject>{airUse, freighUse, groundUse, hotelUse, rentalUse, stationaryUse, vehicleUse};
        insert energyUseList;

        Integer airCount = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCount = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCount = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCount = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCount = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCount = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer importRecordCount = [SELECT COUNT() FROM ImportRecord__c];

        Test.startTest();
        delete [SELECT Id FROM ImportRecord__c];
        Test.stopTest();

        Integer airCountAfter = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCountAfter = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCountAfter = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCountAfter = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCountAfter = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCountAfter = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer importRecordCountAfter = [SELECT COUNT() FROM ImportRecord__c];


        System.assertNotEquals(0, airCount, 'No records to Delete');
        System.assertNotEquals(0, freightCount, 'No records to Delete');
        System.assertNotEquals(0, groundCount, 'No records to Delete');
        System.assertNotEquals(0, hotelCount, 'No records to Delete');
        System.assertNotEquals(0, rentalCount, 'No records to Delete');
        System.assertNotEquals(0, stationaryCount, 'No records to Delete');
        System.assertNotEquals(0, vehicleCount, 'No records to Delete');
        System.assertNotEquals(0, importRecordCount, 'No records to Delete');

        System.assertEquals(0, airCountAfter, 'No records should remain');
        System.assertEquals(0, freightCountAfter, 'No records should remain');
        System.assertEquals(0, groundCountAfter, 'No records should remain');
        System.assertEquals(0, hotelCountAfter, 'No records should remain');
        System.assertEquals(0, rentalCountAfter, 'No records should remain');
        System.assertEquals(0, stationaryCountAfter, 'No records should remain');
        System.assertEquals(0, vehicleCountAfter, 'No records should remain');
        System.assertEquals(0, importRecordCountAfter, 'No records should remain');
    }
}