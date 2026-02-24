/**
 * Created by mverigin on 12/6/22.
 */

public with sharing class NZC_ImportUtils {

    public static Map<SObjectType, String> cachedObjectTypeStringNameMap = new Map<SObjectType, String>();

    public static String getSObjectNameFromRecord(SObject newRecord) {
        SObjectType objectType = newRecord.getSObjectType();
        String objectName = getSObjectNameFromSobjectType(objectType);

        return objectName;
    }

    public static String getSObjectNameFromSobjectType(SObjectType objectType) {
        if (cachedObjectTypeStringNameMap.containsKey(objectType)) {
            return cachedObjectTypeStringNameMap.get(objectType);
        }

        String objectName = objectType.getDescribe().name;
        cachedObjectTypeStringNameMap.put(objectType, objectName);

        return objectName;
    }

    public static List<SObject> chunkSortRecords(List<SObject> unsortedData) {
        NZC_Logging.log('chunk sorting');
        Map<String, List<SObject>> sortedDataMap = new Map<String, List<SObject>>();
        List<SObject> chunkSortedData = new List<SObject>();

        for (SObject record : unsortedData) {
            String recordChunkType = getSObjectNameFromRecord(record);
            if (!sortedDataMap.containsKey(recordChunkType)) {
                NZC_Logging.log('chunk found', recordChunkType);
                sortedDataMap.put(recordChunkType, new List<SObject>());
            }

            sortedDataMap.get(recordChunkType).add(record);
        }

        if (sortedDataMap.size() > 10) {
            NZC_Logging.log('chunk sort error will occur');
        }

        for (List<SObject> sortedChunk : sortedDataMap.values()) {
            chunkSortedData.addAll(sortedChunk);
        }

        NZC_Logging.log('chunk sort complete, chunks found', sortedDataMap.size());
        return chunkSortedData;
    }
}