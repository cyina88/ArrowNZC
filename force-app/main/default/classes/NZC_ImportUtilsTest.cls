/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_ImportUtilsTest {

    @IsTest
    static void testGetSObjectNameFromRecord() {
        Contact testCon = new Contact();

        String results = NZC_ImportUtils.getSObjectNameFromRecord(testCon);
        System.assertEquals('Contact', results, 'expected this to be a contact record');
    }

    @IsTest
    static void testGetSObjectNameFromSobjectType() {
        String results = NZC_ImportUtils.getSObjectNameFromSobjectType(Contact.SObjectType);
        System.assertEquals('Contact', results, 'expected this to be a contact record');
    }

    @IsTest
    static void testChunkSortRecords() {
        List<SObject> unsortedRecords = new List<SObject>();
        Integer chunkErrorAmount = 20;

        for (Integer i = 0; i < chunkErrorAmount; i++) {
            unsortedRecords.add(new Contact());
            unsortedRecords.add(new Account());
        }

        List<SObject> sortedRecords = NZC_ImportUtils.chunkSortRecords(unsortedRecords);
        Integer uniqueChunks = 1;
        for (Integer i = 1; i < sortedRecords.size(); i++) {
            if (sortedRecords.get(i).getSObjectType() != sortedRecords.get(i-1).getSObjectType()) {
                //new chunk
                uniqueChunks++;
            }
        }
        System.assertEquals(2, uniqueChunks, 'expected only 2 chunks of records');
    }
}