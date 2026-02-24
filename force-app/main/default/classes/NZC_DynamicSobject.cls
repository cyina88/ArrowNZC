/**
 * Created by mverigin on 12/12/22.
 */

public with sharing class NZC_DynamicSobject {

    private final String objectType;
    private final Map<String, Object> fieldsData;

    public NZC_DynamicSobject(String incomingobjectType, Map<String, Object> incomingfieldsData) {
        this.objectType = incomingobjectType;
        this.fieldsData = incomingfieldsData;
    }

    private SObject createObject() {
        return NZC_ImportRecordConstants.globalDescribe.get(objectType).newSObject();
    }

    private void populateFields(SObject dynamicObject) {
        for (String fieldName : fieldsData.keySet()) {
            dynamicObject.put(fieldName, fieldsData.get(fieldName));
        }
    }

    public SObject returnObject() {
        SObject newObject = createObject();
        populateFields(newObject);
        return newObject;
    }
}