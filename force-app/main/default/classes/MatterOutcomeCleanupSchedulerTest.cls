@isTest
private class MatterOutcomeCleanupSchedulerTest {

    @isTest
static void testSchedulerCanBeScheduled() {

    Test.startTest();

    String jobId = System.schedule(
        'LexCare Matter Cleanup Test',
        '0 0 23 * * ?',
        new MatterOutcomeCleanupScheduler()
    );

    CronTrigger scheduledJob = [
        SELECT Id, CronExpression
        FROM CronTrigger
        WHERE Id = :jobId
    ];

    System.assertEquals(
        '0 0 23 * * ?',
        scheduledJob.CronExpression
    );

    Test.stopTest();
}
}