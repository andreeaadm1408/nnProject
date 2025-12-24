@IsTest
private class NN_CountrySyncQueueable_Test {
    @IsTest
    static void testQueueableWithMock() {
        Test.setMock(HttpCalloutMock.class, new NN_CountryServiceMock());

        Test.startTest();
        ID jobId = System.enqueueJob(new NN_CountrySyncQueueable());
        Test.stopTest();

        Country__c country = [
                SELECT Name, Alpha2Code__c, Alpha3Code__c, CapitalCity__c, Region__c
                FROM Country__c
                WHERE Alpha2Code__c = 'RO'
                LIMIT 1
        ];

        System.assertNotEquals(null, country);
        System.assertEquals('Romania', country.Name);
        System.assertEquals('RO', country.Alpha2Code__c);
        System.assertEquals('ROU', country.Alpha3Code__c);
        System.assertEquals('Bucharest', country.CapitalCity__c);
        System.assertEquals('Europe', country.Region__c);
    }
}