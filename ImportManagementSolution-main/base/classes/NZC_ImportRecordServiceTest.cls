/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private without sharing class NZC_ImportRecordServiceTest {

    @IsTest
    static void testDeleteImportRecordEURRecords() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        List<Scope3EmssnSrc> otherAssetsList = new List<Scope3EmssnSrc>();
        while (otherAssetsList.size() < 6) {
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

        Scope3CrbnFtprnt footprint = NZC_ImportRecord_DataFactory.createScope3Footprint('procurementFootprint');
        insert footprint;
        Scope3PcmtSummary summary =  NZC_ImportRecord_DataFactory.createProcurementSummary('TestSummaryName', otherAssetsList[5].Id,footprint.Id);
        insert summary;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicProcurementItem(150, 'testCategory', summary.Id));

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

        Scope3PcmtItem procurementItem = NZC_ImportRecord_DataFactory.createProcurement('scope 3 item', summary.Id, 'Categpry', 1500);
        procurementItem.ImportRecord__c = importRecordList.get(7).Id;

        List<SObject> energyUseList = new List<SObject>{airUse, freighUse, groundUse, hotelUse, rentalUse, stationaryUse, vehicleUse, procurementItem};
        insert energyUseList;

        Integer airCount = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCount = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCount = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCount = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCount = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCount = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer Scope3PcmtItemCount = [SELECT COUNT() FROM Scope3PcmtItem];

        Test.startTest();
        NZC_ImportRecordService.deleteImportRecordEURRecords((new Map<Id, ImportRecord__c>(importRecordList)));
        Test.stopTest();

        Integer airCountAfter = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCountAfter = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCountAfter = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCountAfter = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCountAfter = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCountAfter = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer Scope3PcmtItemCountAfter = [SELECT COUNT() FROM Scope3PcmtItem];

        System.assertNotEquals(0, airCount, 'No records to Delete');
        System.assertNotEquals(0, freightCount, 'No records to Delete');
        System.assertNotEquals(0, groundCount, 'No records to Delete');
        System.assertNotEquals(0, hotelCount, 'No records to Delete');
        System.assertNotEquals(0, rentalCount, 'No records to Delete');
        System.assertNotEquals(0, stationaryCount, 'No records to Delete');
        System.assertNotEquals(0, vehicleCount, 'No records to Delete');
        System.assertNotEquals(0, Scope3PcmtItemCount, 'No records to Delete');

        System.assertEquals(0, airCountAfter, 'No should remain');
        System.assertEquals(0, freightCountAfter, 'No should remain');
        System.assertEquals(0, groundCountAfter, 'No should remain');
        System.assertEquals(0, hotelCountAfter, 'No should remain');
        System.assertEquals(0, rentalCountAfter, 'No should remain');
        System.assertEquals(0, stationaryCountAfter, 'No should remain');
        System.assertEquals(0, vehicleCountAfter, 'No should remain');
        System.assertEquals(0, Scope3PcmtItemCountAfter, 'No should remain');
    }

    @IsTest
    static void testCreateAndInsertEURRecords() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        List<Scope3EmssnSrc> otherAssetsList = new List<Scope3EmssnSrc>();
        while (otherAssetsList.size() < 6) {
            otherAssetsList.add(NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceCreate' + otherAssetsList.size()));
        }
        insert otherAssetsList;

        List<ImportRecord__c> importRecordList = new List<ImportRecord__c>();
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(15000, otherAssetsList.get(0).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse(1500, 10000, otherAssetsList.get(1).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicGroundEnergyUse(5001, 6050, otherAssetsList.get(2).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicHotelEnergyUse(5, 20, otherAssetsList.get(3).Id));
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicRentalEnergyUse(2500, otherAssetsList.get(4).Id));

        Scope3CrbnFtprnt footprint = NZC_ImportRecord_DataFactory.createScope3Footprint('procurementFootprint');
        insert footprint;
        Scope3PcmtSummary summary =  NZC_ImportRecord_DataFactory.createProcurementSummary('TestSummaryName', otherAssetsList[5].Id,footprint.Id);
        insert summary;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicProcurementItem(150, 'testCategory', summary.Id));

        List<OtherEmssnFctrSet> otherEmissionSetsList = new List<OtherEmssnFctrSet>();
        while (otherEmissionSetsList.size() < 2) {
            otherEmissionSetsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionSet('ImportServiceCreateEmissionSets' + otherEmissionSetsList.size()));
        }
        insert otherEmissionSetsList;

        ElectricityEmssnFctrSet electricitySet = NZC_ImportRecord_DataFactory.createElectricityEmissionSet('ImportServiceCreateElectricitySet');
        insert electricitySet;

        List<OtherEmssnFctrSetItem> setItemsList = new List<OtherEmssnFctrSetItem>();
        for (OtherEmssnFctrSet factorSet : otherEmissionSetsList) {
            for (String s : new List<String>{'Gasoline', 'Diesel'}) {
                setItemsList.add(NZC_ImportRecord_DataFactory.createOtherEmissionsItem(s, factorSet.Id));
            }
        }
        insert setItemsList;

        StnryAssetEnvrSrc  stationaryAsset = NZC_ImportRecord_DataFactory.createStationaryAsset('ImportServiceCreateStationary', otherEmissionSetsList.get(0).Id, electricitySet.Id);
        insert stationaryAsset;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicStationaryEnergyUse(15000, stationaryAsset.Id));

        VehicleAssetEmssnSrc vehicleAsset = NZC_ImportRecord_DataFactory.createVehiclAsset('ImportServiceCreateVehicle', otherEmissionSetsList.get(1).Id);
        insert vehicleAsset;
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(1003, 5015, vehicleAsset.Id));

        Integer airCount = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCount = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCount = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCount = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCount = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCount = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer procurementCount = [SELECT COUNT() FROM Scope3PcmtItem];

        Test.startTest();
        Map<Id, String> errorMap = NZC_ImportRecordService.createAndInsertEURRecords(importRecordList);
        Test.stopTest();

        Integer airCountAfter = [SELECT COUNT() FROM AirTravelEnrgyUse];
        Integer freightCountAfter = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];
        Integer groundCountAfter = [SELECT COUNT() FROM GroundTravelEnrgyUse];
        Integer hotelCountAfter = [SELECT COUNT() FROM HotelStayEnrgyUse];
        Integer rentalCountAfter = [SELECT COUNT() FROM RentalCarEnrgyUse];
        Integer stationaryCountAfter = [SELECT COUNT() FROM StnryAssetEnrgyUse];
        Integer vehicleCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];
        Integer procurementCountAfter = [SELECT COUNT() FROM Scope3PcmtItem];

        System.assertEquals(0, errorMap.size(), 'expected records to process and insert without errors');
        System.assertEquals(0, airCount, 'expected no records to start');
        System.assertEquals(0, freightCount, 'expected no records to start');
        System.assertEquals(0, groundCount, 'expected no records to start');
        System.assertEquals(0, hotelCount, 'expected no records to start');
        System.assertEquals(0, rentalCount, 'expected no records to start');
        System.assertEquals(0, stationaryCount, 'expected no records to start');
        System.assertEquals(0, vehicleCount, 'expected no records to start');
        System.assertEquals(0, procurementCount, 'expected no records to start');

        System.assertNotEquals(0, airCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, freightCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, groundCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, hotelCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, rentalCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, stationaryCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, vehicleCountAfter, 'expected records to be created and inserted');
        System.assertNotEquals(0, procurementCountAfter, 'expected records to be created and inserted');
    }

    @IsTest
    static void testStampGeneralInfoAndMappings() {
        List<SObject> recordsBeingCreated = new List<SObject>();
        while (recordsBeingCreated.size() < 3) {
            recordsBeingCreated.add( new AirTravelEnrgyUse(
                    StartDate = Date.today().addDays(-1),
                    EndDate = Date.today()
            ));
        }

        Scope3EmssnSrc assetInfo = NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceStamp');
        insert assetInfo;

        ImportRecord__c importInfo = NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(15000, assetInfo.Id);
        insert importInfo;

        ConsumptionSetting__mdt setting = NZC_ImportRecord_DataFactory.setupAirEnergyUseSetting();

        Test.startTest();
        NZC_ImportRecordService.stampGeneralInfoAndMappings(recordsBeingCreated, importInfo, setting);
        Test.stopTest();

        for (SObject stampedRecord : recordsBeingCreated) {
            System.assertNotEquals(null, (Decimal) stampedRecord.get('SegmentDistance'), 'did not stamp import record fields over');
            System.assertNotEquals(null, (String) stampedRecord.get('Scope3EmssnSrcId'), 'did not stamp import record fields over');
            System.assertNotEquals(null, (String) stampedRecord.get('SegmentDistanceUnit'), 'did not stamp import record fields over');
        }
    }

    @IsTest
    static void testGenerateBillingAverage() {
        Integer daysInBetween = 5;
        Integer baseDistance = 1000;
        Scope3EmssnSrc assetInfo = NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceStamp');
        insert assetInfo;

        ImportRecord__c importInfo = NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(baseDistance, assetInfo.Id);
        importInfo.EndDate__c = Date.today();
        importInfo.StartDate__c = Date.today().addDays(-daysInBetween);
        insert importInfo;

        Test.startTest();
        Decimal result = NZC_ImportRecordService.generateBillingAverage( importInfo, NZC_ImportRecordConstants.FIELD_IMPORT_DISTANCE_VALUE);
        Test.stopTest();

        Integer expectedValue = baseDistance / (daysInBetween + 1);
        System.assertEquals(expectedValue, (Integer)result, 'Expected different Billing average');
    }

    @IsTest
    static void testAttachErrorRemoveProcessFlag() {
        Integer amt = 10;
        String expectedError = 'this is an error';
        List<Scope3EmssnSrc> emissionsSources = NZC_ImportRecord_DataFactory.createBulkOtherAsset('ImportServiceAir', amt);
        insert emissionsSources;

        List<ImportRecord__c> importRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionsSources.size(); i++) {
            importRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((50 * i), emissionsSources.get(i).Id));
        }
        insert importRecords;
        Map<Id, ImportRecord__c> importRecordsMap = new Map<Id, ImportRecord__c>(importRecords);

        Map<Id, String> errorMap = new Map<Id, String>();
        for (Id i : importRecordsMap.keySet()) {
            errorMap.put(i, expectedError);
            System.assert(importRecordsMap.get(i).ShouldProcessImportRecord__c, 'record should be flagged');
            System.assertEquals(null, importRecordsMap.get(i).CreationErrors__c, 'no errors should be present');
        }

        NZC_ImportRecordService.attachErrorRemoveProcessFlag(importRecordsMap.keySet(), errorMap);

        for (ImportRecord__c record : [
                SELECT Id, ShouldProcessImportRecord__c, CreationErrors__c
                FROM ImportRecord__c
                WHERE Id IN: importRecordsMap.keySet()
        ]) {
            System.assert(record.ShouldProcessImportRecord__c, 'process flag should stay on for error records');
            System.assertEquals(expectedError, record.CreationErrors__c, 'error was not attached');
        }

    }

    @IsTest
    static void testConvertUnits() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        String expectedUnit = 'UsGallons';
        String startUnit = 'Liters';
        Decimal L_TO_G = 0.264172;

        NZC_UnitConversionUtil.createUnitConversionMatrix(new List<UnitConversionValue__mdt>{
                NZC_ImportRecord_DataFactory.createUnitConversionValue('Liters', expectedUnit, L_TO_G)
        });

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
        ImportRecord__c vehicleImportRecord = NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(unconvertedUnitAmount, 5015, vehicleAsset.Id);
        vehicleImportRecord.StartDate__c = Date.today();
        vehicleImportRecord.EndDate__c = Date.today();
        insert vehicleImportRecord;

        System.assertEquals(startUnit, vehicleImportRecord.ConsumptionUnit__c, 'staring unit was incorrect');

        Integer vehicleCount = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        Test.startTest();
        Map<Id, String> errorMap = NZC_ImportRecordService.createAndInsertEURRecords(new List<ImportRecord__c>{vehicleImportRecord});
        Test.stopTest();

        Integer vehicleCountAfter = [SELECT COUNT() FROM VehicleAssetEnrgyUse];

        System.assertEquals(0, errorMap.size(), 'expected records to process and insert without errors');
        System.assertEquals(0, vehicleCount, 'expected no records to start');
        System.assertNotEquals(0, vehicleCountAfter, 'expected records to be created and inserted');

        VehicleAssetEnrgyUse createdEnergy = [
                SELECT FuelConsumption, FuelConsumptionUnit
                FROM VehicleAssetEnrgyUse
        ];
        System.assertEquals(unconvertedUnitAmount * L_TO_G, createdEnergy.FuelConsumption, 'unit conversion amount incorrect');
        System.assertEquals(expectedUnit, createdEnergy.FuelConsumptionUnit, 'did not convert units');
    }

    @IsTest
    static void testAttachAssetId_externalId() {
        String externalId = 'UniqueExternalId';
        // real prod org would use an actual external Id field not just a text field
        String externalIdFieldName = 'Name';

        ImportRecord__c stationaryImport = NZC_ImportRecord_DataFactory.createBasicStationaryEnergyUse(1, externalId);
        ImportRecord__c vehicleImport = NZC_ImportRecord_DataFactory.createBasicVehicleEnergyUse(1, 1, externalId);
        // custom setting
        ConsumptionSetting__mdt stationarySetting = NZC_ImportRecord_DataFactory.setupStationaryEnergyUseSetting();
        stationarySetting.ExternalIdFieldName__c = externalIdFieldName;
        ConsumptionSetting__mdt vehicleSetting = NZC_ImportRecord_DataFactory.setupVehicleEnergyUseSetting();
        vehicleSetting.ExternalIdFieldName__c = externalIdFieldName;

        StnryAssetEnrgyUse stationaryUse = new StnryAssetEnrgyUse();
        VehicleAssetEnrgyUse vehicleUse = new VehicleAssetEnrgyUse();

        Test.startTest();
        NZC_ImportRecordService.attachAssetId(stationaryUse, stationaryImport, stationarySetting);
        NZC_ImportRecordService.attachAssetId(vehicleUse, vehicleImport, vehicleSetting);
        Test.stopTest();

        System.assertNotEquals(null, stationaryUse.StnryAssetEnvrSrc, 'did not create a stationary Ref from externalId');
        System.assertNotEquals(null, vehicleUse.VehicleAssetEmssnSrc, 'did not create a vehicle Ref from externalId');
        System.assertEquals(externalId, stationaryUse.StnryAssetEnvrSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
        System.assertEquals(externalId, vehicleUse.VehicleAssetEmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
    }

    @IsTest
    static void testAttachAssetId_externalId_Scope3() {
        String externalId = 'UniqueExternalId';
        // real prod org would use an actual external Id field not just a text field
        String externalIdFieldName = 'Name';

        ImportRecord__c airImport = NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(1, externalId);
        ImportRecord__c freightImport = NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse(1, 1, externalId);
        ImportRecord__c groundImport = NZC_ImportRecord_DataFactory.createBasicGroundEnergyUse(1, 1, externalId);
        ImportRecord__c hotelImport = NZC_ImportRecord_DataFactory.createBasicHotelEnergyUse(1, 1, externalId);
        ImportRecord__c rentalImport = NZC_ImportRecord_DataFactory.createBasicRentalEnergyUse(1, externalId);

        ConsumptionSetting__mdt airSetting = NZC_ImportRecord_DataFactory.setupAirEnergyUseSetting();
        airSetting.ExternalIdFieldName__c = externalIdFieldName;
        ConsumptionSetting__mdt freightSetting = NZC_ImportRecord_DataFactory.setupFreightEnergyUseSetting();
        freightSetting.ExternalIdFieldName__c = externalIdFieldName;
        ConsumptionSetting__mdt groundSetting = NZC_ImportRecord_DataFactory.setupGroundEnergyUseSetting();
        groundSetting.ExternalIdFieldName__c = externalIdFieldName;
        ConsumptionSetting__mdt hotelSetting = NZC_ImportRecord_DataFactory.setupHotelEnergyUseSetting();
        hotelSetting.ExternalIdFieldName__c = externalIdFieldName;
        ConsumptionSetting__mdt rentalSetting = NZC_ImportRecord_DataFactory.setupRentalEnergyUseSetting();
        rentalSetting.ExternalIdFieldName__c = externalIdFieldName;

        AirTravelEnrgyUse airUse = new AirTravelEnrgyUse();
        FrgtHaulingEnrgyUse freightUse = new FrgtHaulingEnrgyUse();
        GroundTravelEnrgyUse groundUse = new GroundTravelEnrgyUse();
        HotelStayEnrgyUse hotelUse = new HotelStayEnrgyUse();
        RentalCarEnrgyUse rentalUse = new RentalCarEnrgyUse();

        Test.startTest();
        NZC_ImportRecordService.attachAssetId(airUse, airImport, airSetting);
        NZC_ImportRecordService.attachAssetId(freightUse, freightImport, freightSetting);
        NZC_ImportRecordService.attachAssetId(groundUse, groundImport, groundSetting);
        NZC_ImportRecordService.attachAssetId(hotelUse, hotelImport, hotelSetting);
        NZC_ImportRecordService.attachAssetId(rentalUse, rentalImport, rentalSetting);
        Test.stopTest();

        System.assertNotEquals(null, airUse.Scope3EmssnSrc, 'did not create a Scope3 Ref from externalId');
        System.assertNotEquals(null, freightUse.Scope3EmssnSrc, 'did not create a Scope3 Ref from externalId');
        System.assertNotEquals(null, groundUse.Scope3EmssnSrc, 'did not create a Scope3 Ref from externalId');
        System.assertNotEquals(null, hotelUse.Scope3EmssnSrc, 'did not create a Scope3 Ref from externalId');
        System.assertNotEquals(null, rentalUse.Scope3EmssnSrc, 'did not create a Scope3 Ref from externalId');

        System.assertEquals(externalId, airUse.Scope3EmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
        System.assertEquals(externalId, freightUse.Scope3EmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
        System.assertEquals(externalId, groundUse.Scope3EmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
        System.assertEquals(externalId, hotelUse.Scope3EmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
        System.assertEquals(externalId, rentalUse.Scope3EmssnSrc.get(externalIdFieldName), 'did not attach externalId correctly to field');
    }

    @IsTest
    static void testCreateNonDeratedBills() {
        Integer distanceTraveled = 15000;
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        List<Scope3EmssnSrc> otherAssetsList = new List<Scope3EmssnSrc>();
        otherAssetsList.add(NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceCreate' + otherAssetsList.size()));
        insert otherAssetsList;

        List<ImportRecord__c> importRecordList = new List<ImportRecord__c>();
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse(distanceTraveled, otherAssetsList.get(0).Id));

        Integer airCount = [SELECT COUNT() FROM AirTravelEnrgyUse];

        Test.startTest();
        NZC_ImportCustomSettings.doSplitRecords = false;
        Map<Id, String> errorMap = NZC_ImportRecordService.createAndInsertEURRecords(importRecordList);
        Test.stopTest();

        Integer airCountAfter = [SELECT COUNT() FROM AirTravelEnrgyUse];

        System.assertEquals(0, errorMap.size(), 'expected records to process and insert without errors');
        System.assertEquals(0, airCount, 'expected no records to start');

        System.assertEquals(1, airCountAfter, 'expected single record to be created not multiple');

        AirTravelEnrgyUse airRecord = [
                SELECT Id, SegmentDistance
                FROM AirTravelEnrgyUse
                LIMIT 1
        ];

        Assert.areEqual(distanceTraveled, Integer.valueOf(airRecord.SegmentDistance), 'Single record should not have derated values');
    }

    @IsTest
    static void testCreateNonDeratedBills_Negative() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();

        List<Scope3EmssnSrc> otherAssetsList = new List<Scope3EmssnSrc>();
        otherAssetsList.add(NZC_ImportRecord_DataFactory.createOtherAsset('ImportServiceCreate' + otherAssetsList.size()));
        insert otherAssetsList;

        List<ImportRecord__c> importRecordList = new List<ImportRecord__c>();
        importRecordList.add(NZC_ImportRecord_DataFactory.createBasicFreightEnergyUse(1500, 10000, otherAssetsList.get(0).Id));

        Integer freightCount = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];

        Test.startTest();
        NZC_ImportCustomSettings.doSplitRecords = true;
        Map<Id, String> errorMap = NZC_ImportRecordService.createAndInsertEURRecords(importRecordList);
        Test.stopTest();

        Integer freightCountAfter = [SELECT COUNT() FROM FrgtHaulingEnrgyUse];

        System.assertEquals(0, errorMap.size(), 'expected records to process and insert without errors');
        System.assertEquals(0, freightCount, 'expected no records to start');

        System.assertNotEquals(1, freightCountAfter, 'expected more then 1 record when split bills enabled');
    }

    @IsTest
    static void testAttachErrorRemoveProcessFlag_withoutUpdate() {
        List<ImportRecord__c> testRecords = new List<ImportRecord__c>();
        String initialErrorValue = 'Initial setup value';
        String finalErrorValue = 'this will be in Error Map';

        for (Integer i = 0; i < 10; i++) {
            testRecords.add(new ImportRecord__c(
                    ShouldProcessImportRecord__c = false,
                    CreationErrors__c = initialErrorValue
            ));
        }
        insert testRecords;

        Map<Id, String> errorMap = new Map<Id, String>();
        for (ImportRecord__c record : testRecords) {
            errorMap.put(record.Id, finalErrorValue);
        }

        Test.startTest();
        NZC_ImportRecordService.attachErrorRemoveProcessFlag(testRecords, errorMap, false);
        Test.stopTest();

        for (ImportRecord__c record : testRecords) {
            Assert.isTrue(record.ShouldProcessImportRecord__c, 'in memory flag should be changed with error added');
            Assert.areEqual(finalErrorValue, record.CreationErrors__c, 'in memory record should have error added');
        }

        for (ImportRecord__c databaseRecord : [
                SELECT Id, ShouldProcessImportRecord__c, CreationErrors__c
                FROM ImportRecord__c
                WHERE Id IN: errorMap.keySet()
        ]) {
            Assert.isFalse(databaseRecord.ShouldProcessImportRecord__c, 'data base record should not have updated');
            Assert.areEqual(initialErrorValue, databaseRecord.CreationErrors__c, 'error msg should not have updated');
        }
    }

    @IsTest
    static void testAttachErrorRemoveProcessFlag_withUpdate() {
        List<ImportRecord__c> testRecords = new List<ImportRecord__c>();
        String initialErrorValue = 'Initial setup value';
        String finalErrorValue = 'this will be in Error Map';

        for (Integer i = 0; i < 10; i++) {
            testRecords.add(new ImportRecord__c(
                    ShouldProcessImportRecord__c = false,
                    CreationErrors__c = initialErrorValue
            ));
        }
        insert testRecords;

        Map<Id, String> errorMap = new Map<Id, String>();
        for (ImportRecord__c record : testRecords) {
            errorMap.put(record.Id, finalErrorValue);
        }

        Test.startTest();
        NZC_ImportRecordService.attachErrorRemoveProcessFlag(testRecords, errorMap, true);
        Test.stopTest();

        for (ImportRecord__c record : testRecords) {
            Assert.isTrue(record.ShouldProcessImportRecord__c, 'in memory flag should be changed with error added');
            Assert.areEqual(finalErrorValue, record.CreationErrors__c, 'in memory record should have error added');
        }

        for (ImportRecord__c databaseRecord : [
                SELECT Id, ShouldProcessImportRecord__c, CreationErrors__c
                FROM ImportRecord__c
                WHERE Id IN: errorMap.keySet()
        ]) {
            Assert.isTrue(databaseRecord.ShouldProcessImportRecord__c, 'data base record should have updated flag');
            Assert.areEqual(finalErrorValue, databaseRecord.CreationErrors__c, 'error msg should have updated');
        }
    }
}