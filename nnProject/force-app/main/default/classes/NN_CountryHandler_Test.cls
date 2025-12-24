@IsTest
private class NN_CountryHandler_Test {
    @TestSetup
    static void setup() {
        NN_Utility.createLead('Test DE','DE', true);
        NN_Utility.createLead('Test RO','RO', true);
    }

    @IsTest
    static void testInsertCountry() {
        Country__c country = NN_Utility.createCountry(
                'Romania', 'RO', 'ROU', 'Bucharest', 'Europe', false
        );

        Test.startTest();
        insert country;
        Test.stopTest();

        Lead leadRecord = [SELECT Id, CountryAlpha3Code__c, CountryCapitalCity__c, CountryRegion__c FROM Lead WHERE CountryCode = 'RO'];

        System.assertNotEquals(null, leadRecord);
        System.assertEquals(leadRecord.CountryAlpha3Code__c, country.Alpha3Code__c);
        System.assertEquals(leadRecord.CountryCapitalCity__c, country.CapitalCity__c);
        System.assertEquals(leadRecord.CountryRegion__c, country.Region__c);

    }

    @IsTest
    static void testUpdateCountry() {
        Country__c country = NN_Utility.createCountry(
                'Romania', 'RO', 'ROU', 'Bucharest', 'Europe', true
        );

        Test.startTest();
        country.CapitalCity__c = 'Bucuresti';
        update country;
        Test.stopTest();

        Lead leadRecord = [SELECT Id, CountryCapitalCity__c FROM Lead WHERE CountryCode = 'RO'];

        System.assertNotEquals(null, leadRecord);
        System.assertEquals(leadRecord.CountryCapitalCity__c, country.CapitalCity__c);
        System.assertEquals(leadRecord.CountryCapitalCity__c, 'Bucuresti');
    }
}