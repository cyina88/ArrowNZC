/**
 * Created by mverigin on 1/3/23.
 */

@IsTest
private class NZC_DynamicSobjectTest {
    @IsTest
    static void testCreateObject() {
        Map<String, Object> fieldsToAdd = new Map<String, Object>{
                'FirstName' =>  'myUnique',
                'LastName' => 'UserName',
                'BirthDate' => Date.today()
        };
        NZC_DynamicSobject objectToCreate = new NZC_DynamicSobject('Contact', fieldsToAdd);

        SObject result = objectToCreate.returnObject();
        insert result;

        System.assertEquals('Contact', result.Id.getSobjectType().getDescribe().getName());
        for (String field : fieldsToAdd.keySet()) {
            System.assertEquals(String.valueOf(fieldsToAdd.get(field)), String.valueOf(result.get(field)), 'did not populate field provided');
        }
    }
}