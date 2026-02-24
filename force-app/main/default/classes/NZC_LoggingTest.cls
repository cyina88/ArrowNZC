/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_LoggingTest {

    @IsTest
    static void testLog() {
        NZC_Logging.log('text Log');
        NZC_Logging.log('Object Log', new Contact(FirstName = 'test'));
    }
}