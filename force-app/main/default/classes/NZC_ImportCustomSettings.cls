/**
 * Created by mverigin on 5/2/23.
 */

public with sharing class NZC_ImportCustomSettings {

    @TestVisible
    private static NZCMasterSettings__c cachedSetting {
        get {
            if (cachedSetting == null) {
                try {
                    cachedSetting = NZCMasterSettings__c.getOrgDefaults();
                } catch (Exception e) {
                    NZC_Logging.log('Could not find an org default Import management setting, Using default values', e.getMessage());
                }
            }
            NZC_Logging.log('Found Setting ', cachedSetting);
            return cachedSetting;
        }
        set;
    }

    public static Boolean doTriggerOnInsert {
        get {
            if (doTriggerOnInsert == null) {
                Boolean settingValue = (Boolean) cachedSetting.get('ShouldTriggerOnInsert__c');
                doTriggerOnInsert = settingValue == null? false : settingValue;
            }
            NZC_Logging.log('do insert trigger setting', doTriggerOnInsert);
            return doTriggerOnInsert;
        }
        set {
            doTriggerOnInsert = value;
        }
    }

    public static Boolean doTriggerOnUpdate {
        get {
            if (doTriggerOnUpdate == null) {
                Boolean settingValue = (Boolean) cachedSetting.get('ShouldTriggerOnUpdate__c');
                doTriggerOnUpdate = settingValue == null? false : settingValue;
            }
            NZC_Logging.log('do update trigger setting', doTriggerOnUpdate);
            return doTriggerOnUpdate;
        }
        set {
            doTriggerOnUpdate = value;
        }
    }

    public static Boolean doTriggerOnDelete {
        get {
            if (doTriggerOnDelete == null) {
                Boolean settingValue = (Boolean) cachedSetting.get('ShouldAutodeletechildrecords__c');
                doTriggerOnDelete = settingValue == null? false : settingValue;
            }
            NZC_Logging.log('do Delete trigger setting', doTriggerOnDelete);
            return doTriggerOnDelete;
        }
        set {
            doTriggerOnDelete = value;
        }
    }

    public static Boolean doSplitRecords {
        get {
            if (doSplitRecords == null) {
                Boolean settingValue = (Boolean) cachedSetting.get('ShouldDerateRecords__c');
                doSplitRecords = settingValue == null? false : settingValue;
            }
            NZC_Logging.log('do split records setting', doSplitRecords);
            return doSplitRecords;
        }
        set {
            doSplitRecords = value;
        }
    }

    public static Integer batchSize {
        get {
            if (batchSize == null) {
                Integer settingValue = Integer.valueOf(cachedSetting.get('BatchProcessingSize__c'));
                batchSize = settingValue == null? 200 : settingValue;
            }
            NZC_Logging.log('Batch size: ', batchSize);
            return batchSize;
        }
        set {
            batchSize = value;
        }
    }
}