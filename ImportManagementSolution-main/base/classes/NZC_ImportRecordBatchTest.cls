/**
 * Created by mverigin on 1/5/23.
 */

@IsTest
private class NZC_ImportRecordBatchTest {

    @IsTest
    static void testExecute() {
        NZC_ImportRecord_DataFactory.populateConsumptionSettingsMTD();
        List<Scope3EmssnSrc> emissionSources = new List<Scope3EmssnSrc>();

        for (Integer i = 0; i < 200; i++) {
            emissionSources.add(NZC_ImportRecord_DataFactory.createOtherAsset('BatchExecuteEmissionAsset'+i));
        }
        insert emissionSources;

        List<ImportRecord__c> testImportRecords = new List<ImportRecord__c>();
        for (Integer i = 0; i < emissionSources.size(); i++) {
            testImportRecords.add(NZC_ImportRecord_DataFactory.createBasicAirEnergyUse((1000 * i), emissionSources.get(i).Id));
        }
        insert testImportRecords;

        Integer airRecordCount = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];
        System.assertEquals(0, airRecordCount, 'Expected no air records at start');

        Integer importRecordsNotProcessedCount = [
                SELECT COUNT()
                FROM ImportRecord__c
                WHERE ShouldProcessImportRecord__c = TRUE
        ];
        System.assertNotEquals(0, importRecordsNotProcessedCount, 'expected import records flagged for processing');

        Test.startTest();
        Database.executeBatch(new NZC_ImportRecordBatch(), 200);
        Test.stopTest();

        Integer airRecordCountAfter = [
                SELECT COUNT()
                FROM AirTravelEnrgyUse
        ];

        Integer importRecordsNotProcessedCountAfter = [
                SELECT COUNT()
                FROM ImportRecord__c
                WHERE ShouldProcessImportRecord__c = TRUE
        ];

        System.assertNotEquals(0, airRecordCountAfter, 'No records processed or created');
        System.assertEquals(0, importRecordsNotProcessedCountAfter, 'Expected all flagged records to process');
        System.assert(airRecordCount < airRecordCountAfter, 'Did not create any new air records');
        System.assert(importRecordsNotProcessedCount > importRecordsNotProcessedCountAfter, 'Expected import records to be processed');
    }
}