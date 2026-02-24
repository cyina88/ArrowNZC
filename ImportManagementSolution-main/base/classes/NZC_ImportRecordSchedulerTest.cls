/**
 * Created by mverigin on 9/3/24.
 */

@IsTest
private class NZC_ImportRecordSchedulerTest {
    @IsTest
    static void testBehavior() {

        Datetime dt = Datetime.now().addMinutes(1);
        String CRON_EXP = '0 '+ dt.minute() + ' * ' + dt.day() + ' ' + dt.month() + ' ? ' + dt.year();
        Test.startTest();
        String jobId = System.schedule('Sample_Heading', CRON_EXP, new NZC_ImportRecordScheduler());
        Test.stopTest();

        Assert.isNotNull(jobId, 'did not create scheduled job Id');
    }
}