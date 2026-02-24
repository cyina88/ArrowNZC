/**
 * Created by mverigin on 5/2/23.
 */

@IsTest
private class NZC_ImportCustomSettingsTest {
    // test default population
    @IsTest
    static void testCachedSetting() {
        NZC_ImportRecord_DataFactory.createCustomNZCSettings();

        Assert.isTrue(NZC_ImportCustomSettings.cachedSetting.get('ShouldTriggerOnInsert__c') != null, 'No custom setting returned');
        Assert.isTrue(NZC_ImportCustomSettings.cachedSetting.get('ShouldTriggerOnUpdate__c') != null, 'No custom setting returned');
        Assert.isTrue(NZC_ImportCustomSettings.cachedSetting.get('ShouldDerateRecords__c') != null, 'No custom setting returned');
        Assert.isTrue(NZC_ImportCustomSettings.cachedSetting.get('ShouldAutodeletechildrecords__c') != null, 'No custom setting returned');
    }
    // test no setting created and use defaults
    @IsTest
    static void testValuesDefaulted() {
        Assert.isFalse(NZC_ImportCustomSettings.doTriggerOnInsert, 'No settings record should return default false');
        Assert.isFalse(NZC_ImportCustomSettings.doTriggerOnUpdate, 'No settings record should return default false');
        Assert.isFalse(NZC_ImportCustomSettings.doSplitRecords, 'No settings record should return default false');
        Assert.isFalse(NZC_ImportCustomSettings.doTriggerOnDelete, 'No settings record should return default false');
    }
    // test manual override
    @IsTest
    static void testValueOverride() {
        NZC_ImportCustomSettings.doTriggerOnInsert = true;
        Assert.isTrue(NZC_ImportCustomSettings.doTriggerOnInsert, 'Expected override to make value true');

        NZC_ImportCustomSettings.doTriggerOnUpdate = true;
        Assert.isTrue(NZC_ImportCustomSettings.doTriggerOnUpdate, 'Expected override to make value true');

        NZC_ImportCustomSettings.doSplitRecords = true;
        Assert.isTrue(NZC_ImportCustomSettings.doSplitRecords, 'Expected override to make value true');

        NZC_ImportCustomSettings.doTriggerOnDelete = true;
        Assert.isTrue(NZC_ImportCustomSettings.doTriggerOnDelete, 'Expected override to make value true');
    }
}