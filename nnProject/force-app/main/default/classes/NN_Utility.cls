public with sharing class NN_Utility {
    public static Country__c createCountry(
            String name,
            String alpha2,
            String alpha3,
            String capital,
            String region,
            Boolean executeInsert
    ) {
        Country__c country = new Country__c(
                Name = name,
                Alpha2Code__c = alpha2,
                Alpha3Code__c = alpha3,
                CapitalCity__c = capital,
                Region__c = region,
                Regional_Bloc__c = 'EU'
        );
        if(executeInsert){
            insert country;
        }
        return country;
    }

    public static Lead createLead(String name,
            String countryCode,
            Boolean executeInsert
    ) {
        Lead leadRecord = new Lead(
                LastName = name,
                Company = 'Test Company',
                CountryCode = countryCode
        );
        if(executeInsert){
            insert leadRecord;
        }
        return leadRecord;
    }

}