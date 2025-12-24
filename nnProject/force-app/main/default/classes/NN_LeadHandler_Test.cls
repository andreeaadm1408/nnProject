@IsTest
private class NN_LeadHandler_Test {
    @TestSetup
    static void setup() {
        List<Country__c> countries = new List<Country__c>();
        countries.add(
                NN_Utility.createCountry('Romania', 'RO', 'ROU', 'Bucharest', 'Europe', true));
        countries.add(
                NN_Utility.createCountry('France', 'FR', 'FRA', 'Paris', 'Europe', true));
    }

    @IsTest
    static void testInsertLead() {
        Test.startTest();
        NN_Utility.createLead('Test RO','RO', true);
        Test.stopTest();

        Lead createdLead = [SELECT Id, CountryAlpha3Code__c, CountryCapitalCity__c, CountryRegion__c FROM Lead WHERE CountryCode = 'RO'];
        Country__c roCountry = [SELECT Id, Alpha3Code__c, CapitalCity__c, Region__c FROM Country__c WHERE Alpha2Code__c = 'RO'];

        System.assertNotEquals(null, createdLead);
        System.assertEquals(createdLead.CountryAlpha3Code__c, roCountry.Alpha3Code__c);
        System.assertEquals(createdLead.CountryCapitalCity__c, roCountry.CapitalCity__c);
        System.assertEquals(createdLead.CountryRegion__c, roCountry.Region__c);

    }

    @IsTest
    static void testUpdateLead() {
        Lead leadRecord = NN_Utility.createLead('Test RO','RO', true);

        Test.startTest();
        leadRecord.CountryCode = 'FR';
        update leadRecord;
        Test.stopTest();

        Lead createdLead = [SELECT Id, CountryAlpha3Code__c, CountryCapitalCity__c, CountryRegion__c FROM Lead WHERE CountryCode = 'FR'];
        Country__c frCountry = [SELECT Id, Alpha3Code__c, CapitalCity__c, Region__c FROM Country__c WHERE Alpha2Code__c = 'FR'];

        System.assertNotEquals(null, createdLead);
        System.assertEquals(createdLead.CountryAlpha3Code__c, frCountry.Alpha3Code__c);
        System.assertEquals(createdLead.CountryCapitalCity__c, frCountry.CapitalCity__c);
        System.assertEquals(createdLead.CountryRegion__c, frCountry.Region__c);
    }
}