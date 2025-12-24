@IsTest
private class NN_CountrySyncScheduler_Test {
    @TestSetup
    static void setup() {
        Test.setMock(HttpCalloutMock.class, new NN_CountryServiceMock());
    }

    @IsTest
    static void testSchedulerIsScheduled() {
        Test.setMock(HttpCalloutMock.class, new NN_CountryServiceMock());

        Test.startTest();

        String jobId = System.schedule(
                'Test Country Daily Sync',
                '0 0 0 1 1 ? 2099',
                new NN_CountrySyncScheduler()
        );

        Test.stopTest();

        System.assertNotEquals(null, jobId, 'Scheduled job ID should not be null');
        CronTrigger ct = [ SELECT Id, CronExpression, TimesTriggered, NextFireTime FROM CronTrigger WHERE Id = :jobId LIMIT 1];
        System.assertNotEquals(null, ct, 'CronTrigger should exists');
    }
}