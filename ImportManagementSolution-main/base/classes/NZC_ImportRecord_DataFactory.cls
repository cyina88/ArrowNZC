/**
 * Created by mverigin on 1/3/23.
 */

@IsTest
public class NZC_ImportRecord_DataFactory {

    private static final String BASE_METADATA_ID = 'm024x000{0}M2cJ';

    private static String formatMetadataId(Integer increment) {
        String uniqueIdModifier = '000' + increment;
        return String.format(BASE_METADATA_ID, new List<Object>{uniqueIdModifier.substring(uniqueIdModifier.length()-3,uniqueIdModifier.length())});
    }

    public static UnitConversionValue__mdt createUnitConversionValue(String startUnit, String endUnit, Decimal conversionValue) {
        return new UnitConversionValue__mdt(
                Conversion_Value__c = conversionValue,
                From_Unit__c = startUnit,
                Output_Unit__c = endUnit
        );
    }

    public static ConsumptionUnitConversion__mdt createUnitConversionMapping(String allowedUnit, String unitFieldName, String unitValueField) {
        return new ConsumptionUnitConversion__mdt(
                Allowed_unit__c = allowedUnit,
                Source_unit_field_name__c = unitFieldName,
                Source_value_field_name__c = unitValueField
        );
    }

    public static ConsumptionMapping__mdt createAdditionalMapping(String fromField, String toField, String defaultValue) {
        return new ConsumptionMapping__mdt(
                FromName__c = fromField,
                TooName__c = toField,
                Default__c = defaultValue
        );
    }

    public static void populateConsumptionSettingsMTD() {
        Map<String, ConsumptionSetting__mdt> createdSettings = new Map<String, ConsumptionSetting__mdt>();

        createdSettings.put('AirTravel'.toUpperCase(), setupAirEnergyUseSetting());
        createdSettings.put('FreightHauling'.toUpperCase(), setupFreightEnergyUseSetting());
        createdSettings.put('GroundTravel'.toUpperCase(), setupGroundEnergyUseSetting());
        createdSettings.put('HotelStay'.toUpperCase(), setupHotelEnergyUseSetting());
        createdSettings.put('RentalCar'.toUpperCase(), setupRentalEnergyUseSetting());
        createdSettings.put('StationaryEnergyUse'.toUpperCase(), setupStationaryEnergyUseSetting());
        createdSettings.put('VehicleEnergyUse'.toUpperCase(), setupVehicleEnergyUseSetting());
        createdSettings.put('procurementItem'.toUpperCase(), setupProcurementItemSetting());

        NZC_ConsumptionSettingsMTD.consumptionSettings = createdSettings;
        NZC_ConsumptionSettingsMTD.consumptionObjectMappings = new Map<String, List<ConsumptionGeneralMapping__mdt>>();
        createCustomNZCSettings();
    }

    public static void populateConsumptionMappingsMTD(String settingName, String fromField, String toField, String defaultValue) {
        Map<String, List<ConsumptionMapping__mdt>> mappings = new Map<String, List<ConsumptionMapping__mdt>>();
        Id parentSettingId = NZC_ConsumptionSettingsMTD.consumptionSettings.get(settingName.toUpperCase()).Id;
        mappings.put(parentSettingId, new List<ConsumptionMapping__mdt>{createAdditionalMapping(fromField, toField, defaultValue)});
        NZC_ConsumptionSettingsMTD.consumptionMappings = mappings;
    }

    public static void createCustomNZCSettings() {
        insert new NZCMasterSettings__c(
                Name = 'Default Setting', DoLog__c = true,
                ShouldDerateRecords__c = true, ShouldTriggerOnInsert__c = false,
                ShouldTriggerOnUpdate__c = false, ShouldAutodeletechildrecords__c = true,
                BatchProcessingSize__c = 200);
    }

    public static void populateUnitConversionsMappingMTD(String settingName, String allowedUnit, String unitFieldName, String unitValueField) {
        Map<String, List<ConsumptionUnitConversion__mdt>> unitMappings = new Map<String, List<ConsumptionUnitConversion__mdt>>();
        Id parentSettingId = NZC_ConsumptionSettingsMTD.consumptionSettings.get(settingName.toUpperCase()).Id;
        unitMappings.put(parentSettingId, new List<ConsumptionUnitConversion__mdt>{createUnitConversionMapping(allowedUnit, unitFieldName, unitValueField)});
        NZC_ConsumptionSettingsMTD.consumptionUnitConversion = unitMappings;
    }

    public static ConsumptionSetting__mdt setupAirEnergyUseSetting() {
        return createConsumptionSettingBase(formatMetadataId(1), 'AirTravel', 'AirTravelEnrgyUse', 'SegmentDistanceUnit', 'SegmentDistance',
                null, null, null, null, null,
                null, null);
    }

    public static ConsumptionSetting__mdt setupFreightEnergyUseSetting() {
            return createConsumptionSettingBase(formatMetadataId(2), 'FreightHauling', 'FrgtHaulingEnrgyUse', 'DistanceUnit', 'Distance',
                    'WeightUnit', null, null, null, 'Weight',
                    'Additional_Text_Tag__c', 'FreightHaulingMode');
    }

    public static ConsumptionSetting__mdt setupGroundEnergyUseSetting() {
        return createConsumptionSettingBase(formatMetadataId(3), 'GroundTravel', 'GroundTravelEnrgyUse',
                'DistanceUnit', 'Distance',
                'CurrencyCode', 'TripCost', null, null,
                null, 'Additional_Text_Tag__c', 'ExpenseType');
    }

    public static ConsumptionSetting__mdt setupHotelEnergyUseSetting() {
        return createConsumptionSettingBase(
                formatMetadataId(4), 'HotelStay', 'HotelStayEnrgyUse', null, 'StayNightsCount',
                null, null, null, null,
                'RoomCount', null, null);
    }

    public static ConsumptionSetting__mdt setupRentalEnergyUseSetting() {
        return createConsumptionSettingBase(
                formatMetadataId(5), 'RentalCar', 'RentalCarEnrgyUse', 'DistanceUnit', 'Distance',
                null, null, null, null, null, null, null);
    }

    public static ConsumptionSetting__mdt setupStationaryEnergyUseSetting() {
        return createConsumptionSettingBase(
                formatMetadataId(6), 'StationaryEnergyUse', 'StnryAssetEnrgyUse', null, null,
                'FuelConsumptionUnit', 'FuelConsumption', null,
                null, null, null, null);
    }

    public static ConsumptionSetting__mdt setupVehicleEnergyUseSetting() {
        return createConsumptionSettingBase(
            formatMetadataId(7), 'VehicleEnergyUse', 'VehicleAssetEnrgyUse', 'DistanceUnit', 'Distance',
            'FuelConsumptionUnit', 'FuelConsumption', null,
                null, null, null, null);
    }

    public static ConsumptionSetting__mdt setupProcurementItemSetting() {
        return createConsumptionSettingBase(
                formatMetadataId(8), 'procurementItem', 'Scope3PcmtItem', null, null,
                null, null, null,
                null, 'SpentAmount', 'Additional_Text_Tag__c', 'SpendingCategory1');
    }

    private static ConsumptionSetting__mdt createConsumptionSettingBase(
            String idProvided, String consumptionType, String objectType, String distanceUnit, String distanceValue,
            String consumptionUnitField, String consumptionValueField, String externalIdField,
            String addlConsumptionUnit, String addlValueField,
            String addlReqFieldSource,String addlReqFieldDestination) {

        ConsumptionSetting__mdt createdRecord = new ConsumptionSetting__mdt(
                DeveloperName = consumptionType,
                MasterLabel = consumptionType,
                EURObjType__c = objectType,
                DistanceUnitFieldName__c = distanceUnit,
                DistanceValueFieldName__c = distanceValue,
                ConsumptionUnitFieldName__c = consumptionUnitField,
                ConsumptionValuefieldName__c = consumptionValueField,
                AdditionalConsumptionUnitFieldName__c = addlConsumptionUnit,
                AdditionalConsumptionValuefieldName__c = addlValueField,
                AdtlReqFieldNameSource__c = addlReqFieldSource,
                AdtlReqFieldNameDestination__c = addlReqFieldDestination,
                ExternalIdFieldName__c = externalIdField
        );

        SObject castRecord =(SObject) createdRecord;
        castRecord.put( 'Id' ,idProvided);

        return createdRecord;
    }

    public static ImportRecord__c createBasicAirEnergyUse(Decimal distanceTraveled, String assetId) {
        return createImportRecord(null, null, 'data classification tag', null, 'AirTravel', null, null, 'Kilometers', distanceTraveled, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicFreightEnergyUse(Decimal consumptionValue, Decimal distanceTraveled, String assetId) {
        return createImportRecord(null, null, 'Road', null, 'FreightHauling', 'KG', consumptionValue, 'Kilometers', distanceTraveled, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicGroundEnergyUse(Decimal distanceTraveled, Decimal consumptionValue, String assetId) {
        return createImportRecord(null, null, 'Taxi', 'Gasoline', 'GroundTravel', null, consumptionValue, 'Kilometers', distanceTraveled, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicHotelEnergyUse(Decimal roomCount, Decimal nightCount, String assetId) {
        return createImportRecord(null, roomCount, 'data tag', null, 'HotelStay', null, nightCount, null, null, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicRentalEnergyUse(Decimal distanceTraveled, String assetId) {
        return createImportRecord(null, null, 'data tag', 'Gasoline', 'RentalCar', null, null, 'Kilometers', distanceTraveled, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicStationaryEnergyUse(Decimal consumptionValue, String assetId) {
        return createImportRecord(null, null, 'data tag', 'Diesel', 'StationaryEnergyUse', 'kWh', consumptionValue, null, null, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicVehicleEnergyUse(Decimal consumptionValue, Decimal distanceTraveled, String assetId) {
        return createImportRecord(null, null, 'data tag', 'Gasoline', 'VehicleEnergyUse', 'Liters', consumptionValue, 'Miles', distanceTraveled, assetId,
                Date.today().addMonths(-1), Date.today());
    }

    public static ImportRecord__c createBasicProcurementItem(Decimal spendAmt, String spendCategory, String summaryId) {
        return createImportRecord(null, spendAmt, spendCategory, null, 'procurementItem', null, null, null, null, summaryId,
                Date.today(), null);
    }

    public static ImportRecord__c createImportRecord(
            String addlConsumptionUnit, Decimal addlConsumptionValue, String textTag, String fuelType,
            String consumptionSettingName, String consumptionUnit, Decimal consumptionValue, String distanceUnit, Decimal distanceValue,
            String assetId, Date startDate, Date endDate) {
        return new ImportRecord__c(
                Additional_Consumption_Unit__c = addlConsumptionUnit,
                Additional_Consumption_Value__c = addlConsumptionValue,
                Additional_Text_Tag__c = textTag,
                ConsumptionFuelType__c = fuelType,
                ConsumptionSettingType__c = consumptionSettingName,
                ConsumptionUnit__c = consumptionUnit,
                ConsumptionValue__c = consumptionValue,
                DistanceUnit__c = distanceUnit,
                DistanceValue__c = distanceValue,
                SrcId__c = assetId,
                ShouldProcessImportRecord__c = true,
                StartDate__c = startDate,
                EndDate__c = endDate,
                CreationErrors__c = null
        );
    }

    public static Scope3EmssnSrc createOtherAsset(String name) {
        return new Scope3EmssnSrc(
                Name = name
        );
    }

    public static List<Scope3EmssnSrc> createBulkOtherAsset(String name, Integer amt) {
        List<Scope3EmssnSrc> emissionSources = new List<Scope3EmssnSrc>();

        for (Integer i = 0; i < amt; i++) {
            emissionSources.add(createOtherAsset(name+i));
        }

        return emissionSources;
    }

    public static VehicleAssetEmssnSrc createVehiclAsset(String name, String otherEmissionsId) {
        Id recordTypeId = VehicleAssetEmssnSrc.SObjectType.getDescribe().getRecordTypeInfosByDeveloperName().get('Fleet_Vehicle')?.getRecordTypeId();
        VehicleAssetEmssnSrc createdRecord = new VehicleAssetEmssnSrc(
                Name = name,
                OtherEmssnFctrId =  otherEmissionsId
        );

        if (recordTypeId != null) createdRecord.put('RecordTypeId', recordTypeId);

        return createdRecord;
    }

    public static List<VehicleAssetEmssnSrc> creatBulkVehicleAsset(String name, String otherEmissionsId, Integer amt) {
        List<VehicleAssetEmssnSrc> emissionSources = new List<VehicleAssetEmssnSrc>();

        for (Integer i = 0; i < amt; i++) {
            emissionSources.add(createVehiclAsset(name+i, otherEmissionsId));
        }

        return emissionSources;
    }

    public static StnryAssetEnvrSrc createStationaryAsset(String name, String otherEmissionsId, String electricityEmissionsId) {
        Id recordTypeId = StnryAssetEnvrSrc.SObjectType.getDescribe().getRecordTypeInfosByDeveloperName().get('Commercial_Building')?.getRecordTypeId();

        StnryAssetEnvrSrc createdRecord = new StnryAssetEnvrSrc(
                Name = name,
                OtherEmssnFctrId = otherEmissionsId,
                ElectricityEmssnFctrId = electricityEmissionsId
        );

        if (recordTypeId != null)  createdRecord.put('RecordTypeId', recordTypeId);

        return createdRecord;
    }

    public static Scope3CrbnFtprnt createScope3Footprint(String name) {
        return new Scope3CrbnFtprnt(
                Name = name,
                FootprintStage = NZC_ImportRecordConstants.CARBON_FOOTPRINT_STAGE_COLLECTION
        );
    }

    public static Scope3PcmtSummary createProcurementSummary(String name, String emissionsSourceId, String footprintId) {
        Scope3PcmtSummary createdRecord = new Scope3PcmtSummary(
                Name = name,
                Scope3CrbnFtprntId = footprintId,
                Scope3EmssnSrcId = emissionsSourceId
        );

        return createdRecord;
    }

    public static List<StnryAssetEnvrSrc> creatBulkStationaryAsset(String name, String otherEmissionsId, String electricityEmissionsId, Integer amt) {
        List<StnryAssetEnvrSrc> emissionSources = new List<StnryAssetEnvrSrc>();

        for (Integer i = 0; i < amt; i++) {
            emissionSources.add(createStationaryAsset(name+i, otherEmissionsId, electricityEmissionsId));
        }

        return emissionSources;
    }

    public static OtherEmssnFctrSet createOtherEmissionSet(String name) {
        return new OtherEmssnFctrSet(
                Name = name
        );
    }

    public static OtherEmssnFctrSetItem createOtherEmissionsItem(String fuelType, String otherSetId) {
        return new OtherEmssnFctrSetItem(
                FuelType = fuelType,
                ParentEmissionFactorId = otherSetId,
                CalorificValue = 1
        );
    }

    public static ElectricityEmssnFctrSet createElectricityEmissionSet(String name) {
        return new ElectricityEmssnFctrSet(
                Name = name,
                LocationBasedHydroMixPct = 100,
                MarketBasedHydroMixPct = 100
        );
    }

    public static AirTravelEnrgyUse createAirTravelUse(String name, Decimal distance, String assetId) {
        return new AirTravelEnrgyUse(
                Name = name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                SegmentDistance = distance,
                SegmentDistanceUnit = 'Miles',
                Scope3EmssnSrcId = assetId
        );
    }

    public static FrgtHaulingEnrgyUse createFreightUse(String name, Decimal distance, Decimal weight, String assetId) {
        return new FrgtHaulingEnrgyUse(
                Name = name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                Distance = distance,
                DistanceUnit = 'Miles',
                Weight = weight,
                WeightUnit = 'KG',
                FreightHaulingMode = 'Road',
                Scope3EmssnSrcId = assetId
        );
    }

    public static GroundTravelEnrgyUse createGroundUse(String Name, Decimal distance, Decimal tripCost, String assetId) {
        return new GroundTravelEnrgyUse(
                Name = Name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                ExpenseType = 'Taxi',
                Distance = distance,
                DistanceUnit = 'Miles',
                TripCost = tripCost,
                CurrencyCode = 'USD',
                Scope3EmssnSrcId = assetId
        );
    }

    public static HotelStayEnrgyUse createHotelUse(String Name, Integer nightCount, String assetId) {
        return new HotelStayEnrgyUse(
                Name = Name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                RoomCount = 2,
                StayNightsCount = nightCount,
                Scope3EmssnSrcId = assetId
        );
    }

    public static RentalCarEnrgyUse createRentalCarUse(String Name, Decimal distance, String assetId) {
        return new RentalCarEnrgyUse(
                Name = Name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                Distance = distance,
                DistanceUnit = 'Miles',
                FuelType = 'Gasoline',
                Scope3EmssnSrcId = assetId
        );
    }

    public static StnryAssetEnrgyUse createStationaryUse(String Name, Decimal fuelConsumed, String assetId) {
        return new StnryAssetEnrgyUse(
                Name = Name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                FuelConsumption = fuelConsumed,
                FuelConsumptionUnit = 'kWh',
                FuelType = 'Electricity',
                StnryAssetEnvrSrcId = assetId
        );
    }

    public static VehicleAssetEnrgyUse createVehicleEnergyUse(String Name, Decimal fuelConsumed, Decimal distance, String assetId) {
        return new VehicleAssetEnrgyUse(
                Name = Name,
                StartDate = Date.today().addMonths(-1),
                EndDate = Date.today(),
                FuelType = 'Gasoline',
                FuelConsumption = fuelConsumed,
                FuelConsumptionUnit = 'USGallons',
                Distance = distance,
                DistanceUnit = 'Miles',
                VehicleAssetEmssnSrcId = assetId
        );
    }

    public static Scope3PcmtItem createProcurement(String Name, String summaryId, String spendCategory, Decimal spentAmount) {
        return new Scope3PcmtItem(
                Name = Name,
                ProcurementSummaryId = summaryId,
                SpendingCategory1 = spendCategory,
                SpentAmount = spentAmount
        );
    }
}