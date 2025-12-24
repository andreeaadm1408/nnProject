@IsTest
private class NN_CountryService_Test {

    @IsTest
    static void testSyncCountries_success() {
        Test.setMock(HttpCalloutMock.class, new NN_CountryServiceMock());

        Test.startTest();
        NN_CountryService.syncCountries();
        Test.stopTest();

        List<Country__c> countries = [
                SELECT Name, Alpha2Code__c, Alpha3Code__c, CapitalCity__c, Region__c, Regional_Bloc__c, ApiHash__c
                FROM Country__c
        ];

        System.assertEquals(3, countries.size(), 'Expected 3 countries to be inserted');

        Country__c romania;
        for (Country__c c : countries) {
            if (c.Alpha2Code__c == 'RO') {
                romania = c;
                break;
            }
        }

        System.assertNotEquals(null, romania, 'Romania should exist');
        System.assertEquals('Romania', romania.Name);
        System.assertEquals('ROU', romania.Alpha3Code__c);
        System.assertEquals('Bucharest', romania.CapitalCity__c);
        System.assertEquals('Europe', romania.Region__c);
        System.assertEquals('EU', romania.Regional_Bloc__c);
        System.assertNotEquals(null, romania.ApiHash__c);
    }

    @IsTest
    static void testSyncCountries_noChanges_noDuplicateUpsert() {
        // Arrange
        Test.setMock(HttpCalloutMock.class, new NN_CountryServiceMock());
        NN_CountryService.syncCountries();
        List<Country__c> countries = [SELECT Id FROM Country__c];
        System.assertEquals(3, countries.size(), 'Expected 3 countries to be inserted');

        // Second run – same payload, same hash
        Test.startTest();
        NN_CountryService.syncCountries();
        Test.stopTest();

        List<Country__c> countriesAfterRerun = [SELECT Id FROM Country__c];
        System.assertEquals(3, countries.size(), 'Expected only 3 countries.');
    }
}