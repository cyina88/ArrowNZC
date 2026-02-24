/**
 * Created by mverigin on 1/5/23.
 */

@IsTest
private without sharing class NZC_ImportRecordDataGatewayTest {

    @IsTest
    static void testdeleteEnergyUseRecords() {
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('dataGatewayDeleteTest', 100);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Integer importRecordCount = [
                SELECT COUNT()
                FROM ImportRecord__c
        ];

        Test.startTest();
        NZC_ImportRecordDataGateway.deleteEnergyUseRecords( (List<SObject>) importRecords);
        Test.stopTest();

        Integer importRecordCountAfter = [
                SELECT COUNT()
                FROM ImportRecord__c
        ];

        System.assertNotEquals(0, importRecordCount, 'No records at start');
        System.assertEquals(0, importRecordCountAfter, 'No records deleted');
    }

    @IsTest
    static void testGetAirTravelRelatedRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('dataGatewayAirTest', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();
        List<AirTravelEnrgyUse> airRecords = new List<AirTravelEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            AirTravelEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createAirTravelUse('GetAirTest'+i, (50*i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            airRecords.add(generatedRecord);
        }
        insert airRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('AirTravelEnrgyUse',importRecordIds);
        Test.stopTest();

        System.assertEquals(airRecords.size(), results.size(), 'Expected all air records to be returned');
        System.assertNotEquals(0, results.size(),'no records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetFreightRelatedRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Freight', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse((50 * i),(50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<FrgtHaulingEnrgyUse> energyUseRecords = new List<FrgtHaulingEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            FrgtHaulingEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createFreightUse('Freight Use'+i, (50 * i), (50 * i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('FrgtHaulingEnrgyUse', importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetGroundTravelRelatedRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Ground', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicGroundEnergyUse((50 * i),(50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<GroundTravelEnrgyUse> energyUseRecords = new List<GroundTravelEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            GroundTravelEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createGroundUse('Ground Use'+i, (50 * i), (50 * i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('GroundTravelEnrgyUse', importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetHotelRelatedRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Hotel', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicHotelEnergyUse(i,i, emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<HotelStayEnrgyUse> energyUseRecords = new List<HotelStayEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            HotelStayEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createHotelUse('Hotel Use'+i, i, emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('HotelStayEnrgyUse', importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetRentalCarRelatedRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Rental', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicRentalEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<RentalCarEnrgyUse> energyUseRecords = new List<RentalCarEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            RentalCarEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createRentalCarUse('Rental Use'+ i , (50 * i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('RentalCarEnrgyUse', importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetStnryAssetRelatedRecords() {
        Integer amt = 10;
        OtherEmssnFctrSet stationaryEmissionSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('Stationary Set');
        insert stationaryEmissionSet;

        ElectricityEmssnFctrSet stationaryElectricity = NZC_ImportRecord_DataFactory.createElectricityEmissionSet('StationaryElectricity');
        insert stationaryElectricity;

        List<StnryAssetEnvrSrc> emissionsSources = NZC_ImportRecord_DataFactory.creatBulkStationaryAsset('data gateway Stationary',
                stationaryEmissionSet.Id, stationaryElectricity.Id, amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicStationaryEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<StnryAssetEnrgyUse> energyUseRecords = new List<StnryAssetEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            StnryAssetEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createStationaryUse('Stationary Use'+ i , (50 * i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete('StnryAssetEnrgyUse', importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetVehicleRelatedRecords() {
        Integer amt = 10;
        OtherEmssnFctrSet vehicleEmissionsSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('Vehicle Set');
        insert vehicleEmissionsSet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (String s : new List<String>{'Gasoline', 'Diesel'}) {
            setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, vehicleEmissionsSet.Id));
        }
        insert setItemsList;

        List<VehicleAssetEmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.creatBulkVehicleAsset('data gateway Vehicle',
                vehicleEmissionsSet.Id, amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse((50 * i), (50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> importRecordIds = new Set<Id>();

        List<VehicleAssetEnrgyUse> energyUseRecords = new List<VehicleAssetEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            VehicleAssetEnrgyUse generatedRecord = NZC_ImportRecord_DataFactory.createVehicleEnergyUse('Vehicle Use'+ i , (50 * i), (50 * i), emissionsSources.get(i).Id);
            generatedRecord.ImportRecord__c = importRecords.get(i).Id;
            importRecordIds.add(importRecords.get(i).Id);
            energyUseRecords.add(generatedRecord);
        }
        insert energyUseRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete( new Set<String>{'VehicleAssetEnrgyUse'}, importRecordIds);
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'no results returned');
        System.assertEquals(energyUseRecords.size(), results.size(), 'Expected all generated records returned');
        for (SObject record : results) {
            System.assert(importRecordIds.contains((Id) record.get('ImportRecord__c')), 'returned record did not have matching request Id');
        }
    }

    @IsTest
    static void testGetScope3EmssnSrcName() {
        String testName = 'getOtherAssetName';
        Integer assetAmt = 50;

        List<Scope3EmssnSrc> createdAssets = NZC_ImportRecord_DataFactory.createBulkOtherAsset(testName, assetAmt);
        insert createdAssets;

        Test.startTest();
        Map<String, String> results = NZC_ImportRecordDataGateway.getScope3EmssnSrcName((new Map<String, Scope3EmssnSrc>(createdAssets)).keySet());
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'Did not return any results');
        for (Scope3EmssnSrc asset : createdAssets) {
            System.assert(results.containsKey(asset.Id), 'did not fetch this assets name');
            System.assertEquals(asset.Name, results.get(asset.Id), 'did fetch correct name for this asset');
        }
    }

    @IsTest
    static void testGetVehicleAssetEmssnSrcName() {
        String testName = 'getVehicleAssetName';
        Integer assetAmt = 50;

        OtherEmssnFctrSet vehicleEmissionsSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('Vehicle Set');
        insert vehicleEmissionsSet;

        List<VehicleAssetEmssnSrc> createdAssets = NZC_ImportRecord_DataFactory.creatBulkVehicleAsset(testName, vehicleEmissionsSet.Id, assetAmt);
        insert createdAssets;

        Test.startTest();
        Map<String, String> results = NZC_ImportRecordDataGateway.getVehicleAssetEmssnSrcName((new Map<String, VehicleAssetEmssnSrc>(createdAssets)).keySet());
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'Did not return any results');
        for (VehicleAssetEmssnSrc asset : createdAssets) {
            System.assert(results.containsKey(asset.Id), 'did not fetch this assets name');
            System.assertEquals(asset.Name, results.get(asset.Id), 'did fetch correct name for this asset');
        }
    }

    @IsTest
    static void testGetStnryAssetEnvrSrcName() {
        String testName = 'getStationaryAssetName';
        Integer assetAmt = 50;

        OtherEmssnFctrSet stationaryOtherSet = NZC_ImportRecord_DataFactory.createOtherEmissionSet('Stationary Set');
        insert stationaryOtherSet;
        ElectricityEmssnFctrSet stationaryElectricity = NZC_ImportRecord_DataFactory.createElectricityEmissionSet('StationaryElectricity');
        insert stationaryElectricity;

        List<StnryAssetEnvrSrc> createdAssets = NZC_ImportRecord_DataFactory.creatBulkStationaryAsset(testName, stationaryOtherSet.Id, stationaryElectricity.Id, assetAmt);
        insert createdAssets;

        Test.startTest();
        Map<String, String> results = NZC_ImportRecordDataGateway.getStnryAssetEnvrSrcName((new Map<String, StnryAssetEnvrSrc>(createdAssets)).keySet());
        Test.stopTest();

        System.assertNotEquals(0, results.size(), 'Did not return any results');
        for (StnryAssetEnvrSrc asset : createdAssets) {
            System.assert(results.containsKey(asset.Id), 'did not fetch this assets name');
            System.assertEquals(asset.Name, results.get(asset.Id), 'did fetch correct name for this asset');
        }
    }

    @IsTest
    static void testInsertGeneratedEURRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Hotel', amt);
        insert emissionsSources;

        List<HotelStayEnrgyUse> energyUseRecords = new List<HotelStayEnrgyUse>();
        for (Integer i = 0; i < amt; i++) {
            energyUseRecords.add(NZC_ImportRecord_DataFactory.createHotelUse('Hotel Use'+i, i, emissionsSources.get(i).Id));
        }

        Integer recordCountStart = [
                SELECT COUNT()
                FROM HotelStayEnrgyUse
        ];

        Test.startTest();
        Map<Id, String> results = NZC_ImportRecordDataGateway.insertGeneratedEURRecords((List<SObject>) energyUseRecords);
        Test.stopTest();

        Integer recordCountAfter = [
                SELECT COUNT()
                FROM HotelStayEnrgyUse
        ];

        System.assertEquals(0, results.size(), 'expected no error messages');
        System.assertEquals(amt, recordCountAfter, 'Did not insert records expected');
        System.assertEquals(0, recordCountStart, 'expected no records before insert');
    }

    @IsTest
    static void testUpdateImportRecords() {
        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Freight', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse((50 * i),(50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Set<Id> recordsToReQuery = new Set<Id>();
        for (ImportRecord__c record : importRecords) {
            System.assert(record.ShouldProcessImportRecord__c, 'expected process flag true');
            record.ShouldProcessImportRecord__c = false;
            recordsToReQuery.add(record.Id);
        }

        Test.startTest();
        List<ImportRecord__c> results = NZC_ImportRecordDataGateway.updateImportRecords(importRecords);
        Test.stopTest();

        List<ImportRecord__c> reQueriedRecords = [
                SELECT Id, ShouldProcessImportRecord__c
                FROM ImportRecord__c
                WHERE Id IN: recordsToReQuery
        ];

        System.assertEquals(results.size(), reQueriedRecords.size(), 'did not get all records expected');
        for (ImportRecord__c record : reQueriedRecords) {
            System.assert(!record.ShouldProcessImportRecord__c, 'did not update correctly');
        }
    }

    @IsTest
    static void testDynamicDelete_negative() {
        Set<String> badData = new Set<String>{'MadeUpObject', 'nonExistentObject'};

        Integer amt = 10;
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('data gateway Freight', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse((50 * i),(50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;

        Test.startTest();
        List<SObject> results = NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete(badData, (new Map<Id, ImportRecord__c>(importRecords)).keySet());
        Test.stopTest();

        System.assertEquals(0, results.size(), 'expected empty list returned for bad data');
    }
}