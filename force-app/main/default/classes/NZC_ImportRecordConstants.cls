/**
 * Created by mverigin on 12/6/22.
 */

public with sharing class NZC_ImportRecordConstants {

    public static Map<String, SObjectType> globalDescribe{
        get {
            if (globalDescribe == null) {
                globalDescribe = Schema.getGlobalDescribe();
            }
            return globalDescribe;
        }
        set;
    }

    // Errors
    public final static String ERROR_NO_CONSUMPTION = 'No Consumption rule found on import record';
    public final static String ERROR_NO_CONSUMPTION_MTD = 'No Active metadata rule found';
    public final static String ERROR_START_DATE_AFTER_END_DATE = 'Start date is after end date';
    public final static String ERROR_GAP_FINDING = 'Error in Gap finding Process';

    // object type
    public final static String OBJECT_VEHICLE_ASSET = 'VehicleAssetEmssnSrc';
    public final static String OBJECT_STATIONARY_ASSET = 'StnryAssetEnvrSrc';
    public final static String OBJECT_SCOPE3_ASSET = 'Scope3EmssnSrc';

    // Field names

    // EUR
    public final static String FIELD_EUR_START_DATE = 'StartDate';
    public final static String FIELD_EUR_END_DATE = 'EndDate';
    public final static String FIELD_PCMT_SPEND_DATE = 'SpentDate';
    public final static String FIELD_EUR_NAME = 'Name';
    public final static String FIELD_EUR_IMPORT_RECORD = 'ImportRecord__c';
    public final static String FIELD_EUR_FISCAL_PERIOD = 'Fiscal_Period__c';
    public final static String FIELD_EUR_SCOPE3 = 'Scope3EmssnSrcId';
    public final static String FIELD_EUR_VEHICLE_ASSET = 'VehicleAssetEmssnSrcId';
    public final static String FIELD_EUR_STATIONARY = 'StnryAssetEnvrSrcId';
    public final static String FIELD_EUR_SUMMARY = 'ProcurementSummaryId';
    public final static String FIELD_EUR_FUELTYPE = 'FuelType';
    public final static String FIELD_EUR_ACTIVITYTYPE = 'ActivityType';
    public final static String FIELD_EUR_WASTETYPE = 'WasteType';
    public final static String FIELD_EUR_SPEND_CATEGORY = 'SpendingCategory1';

    public final static String EUR_OBJNAME_AIR = 'AirTravelEnrgyUse';
    public final static String EUR_OBJNAME_FREIGHT = 'FrgtHaulingEnrgyUse';
    public final static String EUR_OBJNAME_GROUND = 'GroundTravelEnrgyUse';
    public final static String EUR_OBJNAME_HOTEL = 'HotelStayEnrgyUse';
    public final static String EUR_OBJNAME_RENTAL = 'RentalCarEnrgyUse';
    public final static String EUR_OBJNAME_STNRY_ASSET = 'StnryAssetEnrgyUse';
    public final static String EUR_OBJNAME_VEHICLE = 'VehicleAssetEnrgyUse';
    public final static String EUR_OBJNAME_WATER = 'StnryAssetWaterActvty';
    public final static String EUR_OBJNAME_WASTE = 'GeneratedWaste';
    public final static String EUR_OBJNAME_PROCUREMENT = 'Scope3PcmtItem';

    // Footprint Values
    public final static String CARBON_FOOTPRINT_STAGE_COLLECTION = 'DataCollection';

    // ImportRecord__c
    public final static String FIELD_IMPORT_SRCID = 'SrcId__c';
    public final static String FIELD_IMPORT_ID = 'Id';
    public final static String FIELD_IMPORT_CONSUMPTION_VALUE = 'ConsumptionValue__c';
    public final static String FIELD_IMPORT_CONSUMPTION_UNIT = 'ConsumptionUnit__c';
    public final static String FIELD_IMPORT_DISTANCE_VALUE = 'DistanceValue__c';
    public final static String FIELD_IMPORT_DISTANCE_UNIT = 'DistanceUnit__c';
    public final static String FIELD_IMPORT_FUELTYPE = 'ConsumptionFuelType__c';
    public final static String FIELD_ADDITIONAL_CONSUMPTION_VALUE = 'Additional_Consumption_Value__c';
    public final static String FIELD_ADDITIONAL_CONSUMPTION_UNIT = 'Additional_Consumption_Unit__c';
    public final static String FIELD_IMPORT_START_DATE = 'StartDate__c';
    public final static String FIELD_IMPORT_END_DATE = 'EndDate__c';

    // MISC

    // batch job related
    //TODO what happens if this gets name spaced?
    public static final String IMPORT_BATCH_NAME = 'NZC_ImportRecordBatch';
    public static final String STATUS_BATCH_COMPLETED = 'Completed';
    public static final String STATUS_BATCH_ABORTED = 'Aborted';
    public static final String STATUS_BATCH_FAILED = 'Failed';
    public static final String STATUS_BATCH_HOLDING = 'Holding';

    // data structures
    public final static Map<String, String> EUR_SRC_LOOKUP_MAP = new Map<String, String>{
            EUR_OBJNAME_AIR => FIELD_EUR_SCOPE3,
            EUR_OBJNAME_FREIGHT => FIELD_EUR_SCOPE3,
            EUR_OBJNAME_GROUND => FIELD_EUR_SCOPE3,
            EUR_OBJNAME_HOTEL => FIELD_EUR_SCOPE3,
            EUR_OBJNAME_RENTAL => FIELD_EUR_SCOPE3,
            EUR_OBJNAME_STNRY_ASSET => FIELD_EUR_STATIONARY,
            EUR_OBJNAME_VEHICLE => FIELD_EUR_VEHICLE_ASSET,
            EUR_OBJNAME_WATER => FIELD_EUR_STATIONARY,
            EUR_OBJNAME_WASTE => FIELD_EUR_STATIONARY,
            EUR_OBJNAME_PROCUREMENT => FIELD_EUR_SUMMARY
    };

    public final static Set<String> EUR_TYPES_WITH_FUELTYPE = new Set<String>{
            EUR_OBJNAME_RENTAL, EUR_OBJNAME_STNRY_ASSET, EUR_OBJNAME_VEHICLE, EUR_OBJNAME_WATER, EUR_OBJNAME_WASTE, EUR_OBJNAME_PROCUREMENT
    };

    public final static Map<String, String> EUR_FUEL_TYPE_LOOKUP_MAP = new Map<String, String>{
            EUR_OBJNAME_RENTAL => FIELD_EUR_FUELTYPE,
            EUR_OBJNAME_STNRY_ASSET => FIELD_EUR_FUELTYPE,
            EUR_OBJNAME_VEHICLE => FIELD_EUR_FUELTYPE,
            EUR_OBJNAME_WATER => FIELD_EUR_ACTIVITYTYPE,
            EUR_OBJNAME_WASTE => FIELD_EUR_WASTETYPE,
            EUR_OBJNAME_PROCUREMENT => FIELD_EUR_SPEND_CATEGORY
    };
}