/**
 * Created by mverigin on 12/9/22.
 */

public with sharing class NZC_ConsumptionSettingsMTD {

    public static Map<String, ConsumptionSetting__mdt> consumptionSettings {
        get {
            if (consumptionSettings == null) {
                consumptionSettings = loadConsumptionSettings();
            }
            return consumptionSettings;
        }
        set {
            if (Test.isRunningTest()) {
                consumptionSettings = value;
            }
        }
    }

    public static Map<String, List<ConsumptionMapping__mdt>> consumptionMappings {
        get {
            if (consumptionMappings == null) {
                consumptionMappings = loadMappingSettings();
            }
            return consumptionMappings;
        }

        set {
            if (Test.isRunningTest()) {
            consumptionMappings = value;
            }
        }
    }

    public static Map<String, List<ConsumptionGeneralMapping__mdt>> consumptionObjectMappings {
        get {
            if (consumptionObjectMappings == null) {
                consumptionObjectMappings = loadObjectMappingSettings();
            }
            return consumptionObjectMappings;
        }

        set {
            if (Test.isRunningTest()) {
                consumptionObjectMappings = value;
            }
        }
    }

    public static Map<String, List<ConsumptionUnitConversion__mdt>> consumptionUnitConversion {
        get {
            if (consumptionUnitConversion == null) {
                consumptionUnitConversion = loadUnitConversionSettings();
            }
            return consumptionUnitConversion;
        }

        set {
            if (Test.isRunningTest()) {
                consumptionUnitConversion = value;
            }
        }
    }

    public static List<ConsumptionMapping__mdt> getConsumptionMapping(String consumptionSettingId) {
        List<ConsumptionMapping__mdt> result = new List<ConsumptionMapping__mdt>();

        if (consumptionMappings != null && consumptionMappings.get(consumptionSettingId) != null) {
            result = consumptionMappings.get(consumptionSettingId);
        }

        return result;
    }

    public static List<ConsumptionGeneralMapping__mdt> getObjectConsumptionMapping(String objectName) {
        List<ConsumptionGeneralMapping__mdt> result = new List<ConsumptionGeneralMapping__mdt>();

        if (consumptionObjectMappings != null && consumptionObjectMappings.get(objectName) != null) {
            result = consumptionObjectMappings.get(objectName);
        }

        return result;
    }

    public static List<ConsumptionUnitConversion__mdt> getUnitConversions(String consumptionSettingId) {
        List<ConsumptionUnitConversion__mdt> result = new List<ConsumptionUnitConversion__mdt>();

        if (consumptionUnitConversion != null && consumptionUnitConversion.get(consumptionSettingId) != null) {
            result = consumptionUnitConversion.get(consumptionSettingId);
        }

        return result;
    }

    private static Map<String, ConsumptionSetting__mdt> loadConsumptionSettings() {
        //TODO only load required settings
        Map<String, ConsumptionSetting__mdt> consumptionSettingsMap = new Map<String, ConsumptionSetting__mdt>();
        Map<String, ConsumptionSetting__mdt> labelSettingsMap = ConsumptionSetting__mdt.getAll();

        for(ConsumptionSetting__mdt setting : labelSettingsMap.values()) {
            if (setting.isActive__c) {
                consumptionSettingsMap.put(setting.DeveloperName.toUpperCase(), setting);
            }
        }

        return consumptionSettingsMap;
    }

    private static Map<String, List<ConsumptionMapping__mdt>> loadMappingSettings() {
        //TODO make more performant by not grabbing everything right away
        Map<String, List<ConsumptionMapping__mdt>> consumptionMappingMap = new Map<String, List<ConsumptionMapping__mdt>>();
        Map<String, ConsumptionMapping__mdt> labelMappingMap = ConsumptionMapping__mdt.getAll();

        for (ConsumptionMapping__mdt mapping : labelMappingMap.values()) {
            if (!consumptionMappingMap.containsKey(mapping.ConsumptionSetting__c)) {
                consumptionMappingMap.put(mapping.ConsumptionSetting__c, new List<ConsumptionMapping__mdt>());
            }
            consumptionMappingMap.get(mapping.ConsumptionSetting__c).add(mapping);
        }

        return consumptionMappingMap;
    }

    private static Map<String, List<ConsumptionGeneralMapping__mdt>> loadObjectMappingSettings() {
        Map<String, List<ConsumptionGeneralMapping__mdt>> consumptionObjectMappingMap = new Map<String, List<ConsumptionGeneralMapping__mdt>>();
        Map<String, ConsumptionGeneralMapping__mdt> systemFormatMap = ConsumptionGeneralMapping__mdt.getAll();

        for (ConsumptionGeneralMapping__mdt mapping : systemFormatMap.values()) {
            if (!consumptionObjectMappingMap.containsKey(mapping.ObjectName__c)) {
                consumptionObjectMappingMap.put(mapping.ObjectName__c, new List<ConsumptionGeneralMapping__mdt>());
            }
            consumptionObjectMappingMap.get(mapping.ObjectName__c).add(mapping);
        }

        return consumptionObjectMappingMap;
    }

    private static Map<String, List<ConsumptionUnitConversion__mdt>> loadUnitConversionSettings() {
        //TODO make more performant by not grabbing everything right away
        Map<String, List<ConsumptionUnitConversion__mdt>> consumptionMappingMap = new Map<String, List<ConsumptionUnitConversion__mdt>>();
        Map<String, ConsumptionUnitConversion__mdt> labelMappingMap = ConsumptionUnitConversion__mdt.getAll();

        for (ConsumptionUnitConversion__mdt conversion : labelMappingMap.values()) {
            if (!consumptionMappingMap.containsKey(conversion.ConsumptionSetting__c)) {
                consumptionMappingMap.put(conversion.ConsumptionSetting__c, new List<ConsumptionUnitConversion__mdt>());
            }
            consumptionMappingMap.get(conversion.ConsumptionSetting__c).add(conversion);
        }

        return consumptionMappingMap;
    }
}